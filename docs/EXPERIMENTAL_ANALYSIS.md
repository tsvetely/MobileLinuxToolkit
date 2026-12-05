# Experimental Performance Analysis

## macOS Results

Mean complete application execution time
in milliseconds, rounded:

| N | Bash | C -O0 | C -O2 | C -O3 | COBOL |
|---:|---:|---:|---:|---:|---:|
| 1000 | 9.76 | 5.05 | 3.61 | 5.59 | 11.11 |
| 10000 | 32.12 | 4.17 | 2.76 | 4.32 | 7.84 |
| 100000 | 261.13 | 4.17 | 2.93 | 4.15 | 7.92 |
| 1000000 | 2555.06 | 4.14 | 3.25 | 3.23 | 13.41 |

All 100 measured executions completed
successfully with correct computational results.

## Analysis

Bash execution time increases substantially
with the number of iterations.

The compiled C implementations demonstrate
significantly lower execution times.

Compiler optimization reduces execution
overhead, although process initialization
limits the observable differences in complete
application measurements.

COBOL demonstrates substantially lower
execution times than Bash for larger inputs.

## Algorithmic Complexity

The source implementations use an iterative
algorithm with O(N) time complexity and
O(1) auxiliary space complexity.

Compiler transformations may alter the
actual executed instructions.

## Mobile Linux

Functional verification completed successfully
for Bash and C.

COBOL is excluded from the mobile experiment
because the compiler is unavailable.

Mobile performance measurements completed successfully.

## Conclusion

The experiments demonstrate the importance
of programming language implementation,
compiler optimization and execution environment.

All tested computational kernels produce
correct results within the supported range.

Performance measurements must be interpreted
within the limitations of each environment.


## Final Experimental Results

- macOS: 100 successful benchmark runs.
- iSH: 80 successful benchmark runs.
- Total: 180 successful benchmark runs.
- Failed benchmark runs: 0.
- Functional verification: 75 successful checks.

### Mobile Performance (iSH)

Mean execution time in milliseconds:

| N | Bash | C -O0 | C -O2 | C -O3 |
|---:|---:|---:|---:|---:|
| 1000 | 265.73 | 5.75 | 5.87 | 6.04 |
| 10000 | 2372.03 | 6.04 | 6.13 | 6.32 |
| 100000 | 23559.12 | 8.15 | 7.06 | 7.25 |
| 1000000 | 255695.67 | 27.57 | 16.42 | 16.25 |

### Disassembly Analysis

| Metric | -O0 | -O2 | -O3 |
|---|---:|---:|---:|
| Text bytes | 5139 | 4652 | 4652 |
| Data bytes | 324 | 324 | 324 |
| BSS bytes | 32 | 32 | 32 |
| Disassembly lines | 1043 | 925 | 925 |

The compute_kernel function has identical
machine code under -O2 and -O3.

Compiler optimization reduces stack memory
accesses and improves register utilization.

At N=1000000, -O3 reduces measured
mobile execution time by approximately 41.06%.

All measurements include process execution
overhead, not only computational kernel time.

Raw measurements: results/
Disassembly evidence: logs/disassembly/

COBOL was successfully tested on macOS
but excluded from mobile measurements
because the compiler was unavailable
in the configured Alpine repositories.
