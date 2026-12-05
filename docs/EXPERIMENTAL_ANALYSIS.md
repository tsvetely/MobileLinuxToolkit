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

Mobile performance measurements are pending.

## Conclusion

The experiments demonstrate the importance
of programming language implementation,
compiler optimization and execution environment.

All tested computational kernels produce
correct results within the supported range.

Performance measurements must be interpreted
within the limitations of each environment.
