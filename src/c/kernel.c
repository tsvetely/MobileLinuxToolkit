/*
 * MobileLinuxToolkit
 * C Computational Kernel
 * Version: 0.1.0
 */

#include "kernel.h"

uint64_t compute_kernel(uint64_t iterations)
{
    uint64_t total = 0;

    for (uint64_t counter = 0;
         counter < iterations;
         counter++) {
        total += counter;
    }

    return total;
}
