/*
 * MobileLinuxToolkit
 * C Kernel Functional Tests
 * Version: 0.1.0
 */

#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>
#include "kernel.h"

int main(void)
{
    const uint64_t cases[] = {
        1, 2, 5, 10, 100,
        1000, 10000, 100000, 1000000
    };

    const size_t count =
        sizeof(cases) / sizeof(cases[0]);

    unsigned int passed = 0;
    unsigned int failed = 0;

    for (size_t i = 0; i < count; i++) {
        uint64_t n = cases[i];
        uint64_t result = compute_kernel(n);
        uint64_t expected = n * (n - 1) / 2;

        int valid = result == expected;

        printf(
            "N=%" PRIu64
            " Result=%" PRIu64
            " Expected=%" PRIu64
            " %s\n",
            n, result, expected,
            valid ? "PASS" : "FAIL"
        );

        if (valid) {
            passed++;
        } else {
            failed++;
        }
    }

    printf("\nPassed: %u\n", passed);
    printf("Failed: %u\n", failed);

    return failed == 0 ? 0 : 1;
}
