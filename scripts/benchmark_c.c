#define _POSIX_C_SOURCE 200809L
#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>
#include <time.h>

extern uint64_t compute_kernel(uint64_t n);

int main(void) {
    uint64_t sizes[] = {1000, 10000, 100000, 1000000};
    volatile uint64_t result = 0;
    struct timespec start, end;
    int repeats = 20;

    for (int i = 0; i < 4; i++) {
        uint64_t n = sizes[i];

        clock_gettime(CLOCK_MONOTONIC, &start);

        for (int r = 0; r < repeats; r++)
            result = compute_kernel(n);

        clock_gettime(CLOCK_MONOTONIC, &end);

        double ns = (end.tv_sec - start.tv_sec) * 1e9
                  + (end.tv_nsec - start.tv_nsec);

        printf("N=%" PRIu64 " Result=%" PRIu64
               " Average=%.2f ns\n",
               n, result, ns / repeats);
    }
    return 0;
}
