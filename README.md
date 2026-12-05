# MobileLinuxToolkit

## Project Overview

MobileLinuxToolkit is an experimental software
project investigating computational performance
and software portability across desktop and
mobile Linux environments.

The same computational algorithm is implemented
in Bash, C and COBOL.

## Architecture

Each implementation separates the computational
kernel from the interactive application logic.

The applications follow a finite state machine:

INPUT -> VALIDATE -> COMPUTE -> REPORT
      -> REPEAT -> EXIT

## Algorithm

The computational kernel calculates the sum
of integers from 0 to N-1 using iteration.

Time complexity: O(N)
Space complexity: O(1)

Supported input range: 1 to 1000000.

The arithmetic series formula is used
independently to validate computational results.

## Build and Execution

    make all
    make test
    make test-interactive

Individual applications:

    make run-bash
    make run-c
    make run-cobol

On iSH without GnuCOBOL:

    make bash c
    make test-bash test-c

## Experimental Benchmark

    python3 scripts/benchmark_all.py

The benchmark measures complete application
execution using a monotonic performance timer.

Experimental configurations:

- Bash
- C with -O0
- C with -O2
- C with -O3
- COBOL

Input sizes:

- 1000
- 10000
- 100000
- 1000000

Each configuration includes one warm-up
and five measured executions.

Results are exported to CSV with minimum,
maximum, mean, median and standard deviation.

## Software Verification

macOS:

- 27 successful kernel tests.
- 30 successful integration checks.
- 100 successful benchmark measurements.

iPhone / iSH:

- 18 successful kernel tests.
- Performance experiment in progress.
- COBOL unavailable in configured repositories.

Total completed functional verification
checks: 75.

## Documentation

- docs/REQUIREMENTS.md
- docs/ARCHITECTURE.md
- docs/ALGORITHM.md
- docs/METHODOLOGY.md
- docs/TESTING.md
- docs/LIMITATIONS.md

## Project Structure

    src/       Language implementations
    tests/     Automated software verification
    scripts/   Experimental automation
    docs/      Technical documentation
    logs/      Execution evidence
    results/   Experimental datasets
    Makefile   Build automation

## Limitations

Desktop and mobile measurements represent
different hardware and execution environments.

iSH uses x86 emulation on an ARM-based device.
Performance differences cannot be attributed
exclusively to programming language efficiency.

## Author

Faculty number: F128191
Academic project, 2026.
