#!/bin/bash
# Lab01 evidence: three ways to run the Bash kernel.
#   1) parameter passed when starting a script   (new process)
#   2) internal function after `source`          (same process)
#   3) separate script started from this script  (new process, stdout capture)
# Timing uses $EPOCHREALTIME (Bash >= 5); on older Bash it is reported as n/a.
N=${1:-1000}
REPS=${2:-5}
HERE=$(dirname "$0")
. "$HERE/../../src/bash/kernel.sh" || exit 1

now_us() { if [ -n "${EPOCHREALTIME:-}" ]; then echo "${EPOCHREALTIME/./}"; else echo ""; fi; }

echo "bash_version=$BASH_VERSION"
echo "parent_pid=$$"
echo "N=$N repetitions=$REPS"
echo

echo "--- way 1: parameter at script start: bash bash_args.sh $N"
bash "$HERE/bash_args.sh" "$N"
echo

echo "--- way 2: internal function (source + call)"
compute_kernel "$N"
echo "function_ran_in_pid=$$ result=$KERNEL_RESULT (no new process)"
echo

echo "--- way 3: separate script, result via stdout: r=\$(bash bash_child.sh $N)"
r=$(bash "$HERE/bash_child.sh" "$N" 2>"${TMPDIR:-/tmp}/lab01_child.$$")
cat "${TMPDIR:-/tmp}/lab01_child.$$"; rm -f "${TMPDIR:-/tmp}/lab01_child.$$"
echo "captured_result=$r"
echo

echo "--- timing (microseconds, $REPS runs each)"
if [ -z "$(now_us)" ]; then
  echo "timing=n/a (EPOCHREALTIME unsupported in this Bash)"
  exit 0
fi
echo "way,run,elapsed_us,result"
for run in $(seq 1 "$REPS"); do
  t0=$(now_us); out=$(bash "$HERE/bash_args.sh" "$N" | sed -n 's/^result=//p'); t1=$(now_us)
  echo "1_args_new_process,$run,$((t1 - t0)),$out"
done
for run in $(seq 1 "$REPS"); do
  t0=$(now_us); compute_kernel "$N"; t1=$(now_us)
  echo "2_function_same_process,$run,$((t1 - t0)),$KERNEL_RESULT"
done
for run in $(seq 1 "$REPS"); do
  t0=$(now_us); out=$(bash "$HERE/bash_child.sh" "$N" 2>/dev/null); t1=$(now_us)
  echo "3_child_script_capture,$run,$((t1 - t0)),$out"
done
