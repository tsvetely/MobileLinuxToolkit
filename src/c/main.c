#define _POSIX_C_SOURCE 200809L

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <inttypes.h>
#include <string.h>
#include <time.h>

#include "kernel.h"

typedef enum {
    ST_INPUT,
    ST_VALIDATE,
    ST_COMPUTE,
    ST_REPORT,
    ST_REPEAT,
    ST_EXIT
} State;

static int read_input(char *buffer, size_t size)
{
    if (fgets(buffer, size, stdin) == NULL) {
        return 0;
    }

    char *newline = strchr(buffer, '\n');

    if (newline != NULL) {
        *newline = '\0';
    } else {
        int ch;
        while ((ch = getchar()) != '\n' && ch != EOF) {
        }
        buffer[0] = '\0';
    }

    size_t start = strspn(buffer, " \t");

    if (start > 0) {
        memmove(buffer, buffer + start,
                strlen(buffer + start) + 1);
    }

    size_t length = strlen(buffer);

    while (length > 0 &&
           (buffer[length - 1] == ' ' ||
            buffer[length - 1] == '\t')) {
        buffer[--length] = '\0';
    }

    return 1;
}

int main(void)
{
    State current_state = ST_INPUT;
    State next_state = ST_INPUT;

    char input[128];
    char repeat_choice[128];

    uint64_t iterations = 0;
    uint64_t total = 0;
    uint64_t expected = 0;

    int64_t elapsed_us = 0;

    struct timespec start;
    struct timespec end;

    const char *validation_status = "";

    printf("==============================\n");
    printf(" MobileLinuxToolkit\n");
    printf(" C Implementation\n");
    printf(" Version 0.1.0\n");
    printf("==============================\n");

    while (current_state != ST_EXIT) {

        switch (current_state) {

        case ST_INPUT:

            printf("\nEnter iterations (1-1000000): ");
            fflush(stdout);

            if (read_input(input, sizeof(input))) {
                next_state = ST_VALIDATE;
            } else {
                next_state = ST_EXIT;
            }

            break;

        case ST_VALIDATE:

            if (strlen(input) < 1 ||
                strlen(input) > 7 ||
                strspn(input, "0123456789") != strlen(input)) {

                printf("ERROR: Invalid input.\n");
                next_state = ST_INPUT;

            } else {

                iterations = strtoull(input, NULL, 10);

                if (iterations < 1 || iterations > 1000000) {

                    printf("ERROR: Value out of range.\n");
                    next_state = ST_INPUT;

                } else {

                    next_state = ST_COMPUTE;
                }
            }

            break;

        case ST_COMPUTE:

            if (clock_gettime(CLOCK_MONOTONIC, &start) != 0) {
                perror("clock_gettime");
                return EXIT_FAILURE;
            }

            total = compute_kernel(iterations);

            if (clock_gettime(CLOCK_MONOTONIC, &end) != 0) {
                perror("clock_gettime");
                return EXIT_FAILURE;
            }

            elapsed_us =
                ((int64_t)end.tv_sec - start.tv_sec) * 1000000
                + ((int64_t)end.tv_nsec - start.tv_nsec) / 1000;

            next_state = ST_REPORT;

            break;

        case ST_REPORT:

            expected = iterations * (iterations - 1) / 2;

            validation_status =
                (total == expected) ? "PASS" : "FAIL";

            printf("\n=== COMPUTATION RESULT ===\n");
            printf("Iterations: %" PRIu64 "\n", iterations);
            printf("Computed sum: %" PRIu64 "\n", total);
            printf("Expected sum: %" PRIu64 "\n", expected);
            printf("Execution time: %" PRId64 " us\n", elapsed_us);
            printf("Validation: %s\n", validation_status);

            if (elapsed_us < 0) {
                printf("WARNING: Invalid timing measurement.\n");
            }

            next_state = ST_REPEAT;

            break;

        case ST_REPEAT:

            printf("\nRepeat? (y/n): ");
            fflush(stdout);

            if (!read_input(repeat_choice,
                            sizeof(repeat_choice))) {

                next_state = ST_EXIT;

            } else if (strcmp(repeat_choice, "y") == 0 ||
                       strcmp(repeat_choice, "Y") == 0) {

                next_state = ST_INPUT;

            } else if (strcmp(repeat_choice, "n") == 0 ||
                       strcmp(repeat_choice, "N") == 0) {

                next_state = ST_EXIT;

            } else {

                printf("ERROR: Enter y or n.\n");
                next_state = ST_REPEAT;
            }

            break;

        default:

            printf("ERROR: Unknown state.\n");
            return EXIT_FAILURE;
        }

        current_state = next_state;
    }

    printf("\nProgram terminated.\n");

    return EXIT_SUCCESS;
}
