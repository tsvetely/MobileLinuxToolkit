# Algorithm Design Specification

Project: MobileLinuxToolkit
Faculty number: F128191
Version: 0.1.0

## 1. Objective

Implement an equivalent computational
algorithm in Bash, C and COBOL.

## 2. Mathematical Model

S(N) = sum of integers from 0 to N-1

Expected result:

S(N) = N * (N - 1) / 2

The formula is used for validation.
The implementation must use a loop.

## 3. Input Specification

Parameter: iterations
Type: positive integer
Minimum: 1
Maximum: 1000000

## 4. Output Specification

- Computed sum
- Elapsed execution time in microseconds
- Validation status

## 5. Shared Data Model

current_state
next_state
iterations
counter
total
start_us
end_us
elapsed_us
repeat_choice

## 6. State Machine

ST_INPUT
ST_VALIDATE
ST_COMPUTE
ST_REPORT
ST_REPEAT
ST_EXIT

Invalid input returns to ST_INPUT.

Valid input proceeds to ST_COMPUTE.

After reporting the result,
the user may repeat or exit.

## 7. Computational Kernel

FUNCTION compute_kernel(N)

    total = 0

    FOR counter = 0 TO N - 1
        total = total + counter
    END FOR

    RETURN total

END FUNCTION

## 8. Computational Complexity

Time complexity: O(N)
Space complexity: O(1)

## 9. Numeric Constraints

Maximum input: 1000000

Maximum result: 499999500000

The C implementation uses uint64_t.

All implementations must support
the required numeric range.

## 10. Validation Cases

N = 1        Expected = 0
N = 2        Expected = 1
N = 5        Expected = 10
N = 10       Expected = 45
N = 100      Expected = 4950
N = 1000     Expected = 499500
N = 10000    Expected = 49995000
N = 100000   Expected = 4999950000
N = 1000000  Expected = 499999500000

Invalid inputs:

- Empty input
- Zero
- Negative integers
- Non-numeric values
- Values above 1000000

## 11. Implementation Principles

Separate the computational kernel
from the user interface.

Maintain equivalent behavior
across programming languages.

Validate results before benchmarking.

Preserve actual experimental data.

## 12. Implementation Status

Algorithm designed.
Implementation pending.
