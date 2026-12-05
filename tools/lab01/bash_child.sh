#!/bin/bash
# Lab01 evidence helper: a separate Bash script that computes the kernel.
# Receives N as $1, prints its own PID on stderr and the result on stdout.
. "$(dirname "$0")/../../src/bash/kernel.sh" || exit 1
echo "child_pid=$$" >&2
compute_kernel "$1"
echo "$KERNEL_RESULT"
