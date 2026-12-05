#!/bin/bash
# Lab01 evidence helper: N is passed as a command-line parameter ($1).
. "$(dirname "$0")/../../src/bash/kernel.sh" || exit 1
if [ $# -ne 1 ]; then echo "usage: $0 N" >&2; exit 2; fi
echo "script_pid=$$ argc=$# arg1=$1"
compute_kernel "$1"
echo "result=$KERNEL_RESULT"
