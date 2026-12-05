import shutil
#!/usr/bin/env python3

import csv
import os
import platform
import re
import statistics
import subprocess
import time
from pathlib import Path
from datetime import datetime

ROOT = Path(__file__).resolve().parents[1]
os.chdir(ROOT)

SIZES = [1000, 10000, 100000, 1000000]
REPEATS = 5

stamp = datetime.now().strftime("%Y%m%d_%H%M%S_%f")
output = Path("results") / (
    platform.system().lower() + "_" + stamp
)
output.mkdir(parents=True, exist_ok=False)

build = Path("build/benchmark")
build.mkdir(parents=True, exist_ok=True)

def compile_program(command):
    print("Compiling:", " ".join(command), flush=True)
    subprocess.run(command, check=True)

configurations = [
    ("Bash", "N/A", ["bash", "src/bash/main.sh"])
]

for opt in ["O0", "O2", "O3"]:
    executable = str(build / ("c_" + opt))

    compile_program([
        "cc", "-std=c11", "-Wall", "-Wextra",
        "-" + opt,
        "src/c/main.c", "src/c/kernel.c",
        "-o", executable
    ])

    configurations.append(
        ("C", "-" + opt, [executable])
    )

cobol = str(build / "cobol")

if shutil.which("cobc"):
    compile_program([
        "cobc", "-x", "-free", "-Wall",
        "src/cobol/main.cob",
        "src/cobol/kernel.cob",
        "-o", cobol
    ])
    
    configurations.append(
        ("COBOL", "default", [cobol])
    )
else:
    print("SKIP: COBOL compiler unavailable")


with (output / "environment.txt").open("w") as f:
    f.write(platform.platform() + "\n")
    f.write("Architecture: " + platform.machine() + "\n")
    f.write("Timer: time.perf_counter_ns\n")
    f.write(str(time.get_clock_info("perf_counter")) + "\n")
    f.write("Scope: complete application execution\n")
    f.write("Warm-up: 1 per configuration and size\n")
    f.write("Measured runs: 5\n")

    for command in [
        ["bash", "--version"],
        ["cc", "--version"],
        ["cobc", "--version"]
    ]:
        if not shutil.which(command[0]):
            f.write(command[0] + ": unavailable\n")
            continue
        result = subprocess.run(
            command, capture_output=True, text=True
        )
        f.write(result.stdout + result.stderr + "\n")

    for language, opt, command in configurations:
        f.write(
            language + " " + opt + ": "
            + " ".join(command) + "\n"
        )

def measure(command, n):
    start = time.perf_counter_ns()

    result = subprocess.run(
        command,
        input=f"{n}\nn\n",
        text=True,
        capture_output=True
    )

    elapsed = time.perf_counter_ns() - start
    expected = n * (n - 1) // 2

    match = re.search(
        r"Computed sum:\s*(\d+)", result.stdout
    )

    actual = int(match.group(1)) if match else None

    valid = (
        result.returncode == 0
        and actual == expected
        and "Validation: PASS" in result.stdout
    )

    return elapsed, actual, expected, valid, result

raw_fields = [
    "language", "optimization", "iterations",
    "run", "elapsed_ns", "computed_sum",
    "expected_sum", "exit_code", "validation"
]

summary_fields = [
    "language", "optimization", "iterations",
    "successful_runs", "failed_runs",
    "min_ns", "max_ns", "mean_ns",
    "median_ns", "stdev_ns"
]

failures = 0

with (output / "raw.csv").open("w", newline="") as raw, \
     (output / "summary.csv").open("w", newline="") as summary, \
     (output / "execution.log").open("w") as log:

    rw = csv.writer(raw)
    sw = csv.writer(summary)

    rw.writerow(raw_fields)
    sw.writerow(summary_fields)

    for language, opt, command in configurations:
        for n in SIZES:
            times = []

            for run in range(REPEATS + 1):
                elapsed, actual, expected, valid, result = \
                    measure(command, n)

                status = "PASS" if valid else "FAIL"

                log.write(
                    f"\n{language} {opt} N={n} "
                    f"Run={run} {status}\n"
                )
                log.write(result.stdout + result.stderr)
                log.flush()

                if run == 0:
                    if not valid:
                        failures += 1
                    continue

                rw.writerow([
                    language, opt, n, run, elapsed,
                    actual, expected, result.returncode,
                    status
                ])
                raw.flush()

                if valid:
                    times.append(elapsed)
                else:
                    failures += 1

                print(
                    f"{language:6} {opt:7} N={n:7} "
                    f"Run={run} {elapsed / 1e6:.6f} ms "
                    f"{status}",
                    flush=True
                )

            metrics = [
                min(times),
                max(times),
                statistics.mean(times),
                statistics.median(times),
                statistics.stdev(times)
                if len(times) > 1 else ""
            ] if times else [""] * 5

            sw.writerow([
                language, opt, n, len(times),
                REPEATS - len(times), *metrics
            ])
            summary.flush()

print("\nResults:", output)
print("Failed executions:", failures)
raise SystemExit(1 if failures else 0)
