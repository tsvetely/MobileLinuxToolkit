/*
 * write_u64.c - Lab01 evidence helper (MobileLinuxToolkit, F128191).
 * Calls the real compute_kernel(1000000) and stores the result twice:
 *   argv[1]: 8-byte binary uint64_t in the machine's native byte order
 *   argv[2]: decimal text (ASCII digits, no newline)
 * Used to compare binary vs. text representation and endianness with xxd.
 */
#include <inttypes.h>
#include <stdio.h>
#include <stdint.h>
#include "kernel.h"

int main(int argc, char **argv)
{
    if (argc != 3) {
        fprintf(stderr, "usage: %s BINARY_OUT TEXT_OUT\n", argv[0]);
        return 2;
    }
    uint64_t sum = compute_kernel(1000000);

    FILE *bin = fopen(argv[1], "wb");
    FILE *txt = fopen(argv[2], "w");
    if (bin == NULL || txt == NULL) {
        perror("fopen");
        return 1;
    }
    if (fwrite(&sum, sizeof sum, 1, bin) != 1) {
        perror("fwrite");
        return 1;
    }
    fprintf(txt, "%" PRIu64, sum);
    fclose(bin);
    fclose(txt);

    const unsigned char *p = (const unsigned char *)&sum;
    printf("value_decimal=%" PRIu64 "\n", sum);
    printf("value_hex=0x%016" PRIx64 "\n", sum);
    printf("sizeof_uint64=%zu\n", sizeof sum);
    printf("first_byte_in_memory=0x%02x\n", p[0]);
    printf("byte_order=%s\n", (p[0] == (sum & 0xffu)) ? "little-endian" : "big-endian");
    return 0;
}
