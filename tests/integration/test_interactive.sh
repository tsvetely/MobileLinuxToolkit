#!/bin/bash

# MobileLinuxToolkit
# Interactive Integration Tests
# Version: 0.1.0

set -u

passed=0
failed=0

check() {
    local description="$1"
    local expected="$2"
    local output="$3"

    if printf '%s\n' "$output" | grep -Fq -- "$expected"; then
        printf 'PASS: %s\n' "$description"
        passed=$((passed + 1))
    else
        printf 'FAIL: %s\n' "$description"
        printf 'Expected: %s\n' "$expected"
        failed=$((failed + 1))
    fi
}

run_tests() {
    local language="$1"
    shift

    local output
    local status

    printf '\n========================================\n'
    printf '%s Interactive Tests\n' "$language"
    printf '========================================\n'

    output=$(printf '\nabc\n0\n-5\n1000001\n1\ny\n1000000\nx\nn\n' \
        | "$@" 2>&1)

    status=$?

    printf '%s\n' "$output"

    check "Invalid input rejected" \
        "ERROR: Invalid input." "$output"

    check "Out-of-range input rejected" \
        "ERROR: Value out of range." "$output"

    check "Minimum input accepted" \
        "Iterations: 1" "$output"

    check "Minimum result correct" \
        "Computed sum: 0" "$output"

    check "Maximum input accepted" \
        "Iterations: 1000000" "$output"

    check "Maximum result correct" \
        "Computed sum: 499999500000" "$output"

    check "Invalid repeat choice rejected" \
        "ERROR: Enter y or n." "$output"

    check "Normal termination" \
        "Program terminated." "$output"

    local validation_count
    validation_count=$(printf '%s\n' "$output" \
        | grep -c 'Validation: PASS')

    if [ "$validation_count" -eq 2 ]; then
        echo "PASS: Both computations validated"
        passed=$((passed + 1))
    else
        echo "FAIL: Expected two successful validations"
        failed=$((failed + 1))
    fi

    if [ "$status" -eq 0 ]; then
        echo "PASS: Application exit code"
        passed=$((passed + 1))
    else
        echo "FAIL: Application exit code: $status"
        failed=$((failed + 1))
    fi
}

run_tests "Bash" "${BASH_BIN:-bash}" src/bash/main.sh

run_tests "C" \
    "${C_APP:-./build/c/mobile_linux_toolkit}"

run_tests "COBOL" \
    "${COBOL_APP:-./build/cobol/mobile_linux_toolkit}"

printf '\n========================================\n'
echo "Integration Test Summary"
printf '========================================\n'
echo "Passed: $passed"
echo "Failed: $failed"
echo "Total: $((passed + failed))"

if [ "$failed" -eq 0 ]; then
    echo "All interactive integration checks passed."
    exit 0
fi

exit 1
