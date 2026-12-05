#!/bin/bash

# MobileLinuxToolkit
# Bash State Machine
# Version: 0.1.0

source "$(dirname "${BASH_SOURCE[0]}")/kernel.sh" || exit 1

current_state="ST_INPUT"
next_state=""
iterations=0
total=0
start_us=0
end_us=0
elapsed_us=0
expected=0
repeat_choice=""
validation_status=""

echo "=============================="
echo " MobileLinuxToolkit"
echo " Bash Implementation"
echo " Version 0.1.0"
echo "=============================="

while [[ "$current_state" != "ST_EXIT" ]]; do

    case "$current_state" in

        ST_INPUT)
            echo
            if read -r -p "Enter iterations (1-1000000): " iterations; then
                next_state="ST_VALIDATE"
            else
                next_state="ST_EXIT"
            fi
            ;;

        ST_VALIDATE)
            if [[ ! "$iterations" =~ ^[0-9]{1,7}$ ]]; then
                echo "ERROR: Invalid input."
                next_state="ST_INPUT"

            elif (( 10#$iterations < 1 ||
                    10#$iterations > 1000000 )); then
                echo "ERROR: Value out of range."
                next_state="ST_INPUT"

            else
                iterations=$((10#$iterations))
                next_state="ST_COMPUTE"
            fi
            ;;

        ST_COMPUTE)
            start_us=${EPOCHREALTIME/./}

            compute_kernel "$iterations"

            end_us=${EPOCHREALTIME/./}

            total="$KERNEL_RESULT"
            elapsed_us=$((end_us - start_us))

            next_state="ST_REPORT"
            ;;

        ST_REPORT)
            expected=$((iterations * (iterations - 1) / 2))

            if [[ "$total" == "$expected" ]]; then
                validation_status="PASS"
            else
                validation_status="FAIL"
            fi

            echo
            echo "=== COMPUTATION RESULT ==="
            echo "Iterations: $iterations"
            echo "Computed sum: $total"
            echo "Expected sum: $expected"
            echo "Execution time: $elapsed_us us"
            echo "Validation: $validation_status"

            if (( elapsed_us < 0 )); then
                echo "WARNING: Invalid timing measurement."
            fi

            next_state="ST_REPEAT"
            ;;

        ST_REPEAT)
            echo

            if ! read -r -p "Repeat? (y/n): " repeat_choice; then
                next_state="ST_EXIT"
            else
                case "$repeat_choice" in
                    y|Y)
                        next_state="ST_INPUT"
                        ;;
                    n|N)
                        next_state="ST_EXIT"
                        ;;
                    *)
                        echo "ERROR: Enter y or n."
                        next_state="ST_REPEAT"
                        ;;
                esac
            fi
            ;;

        *)
            echo "ERROR: Unknown state."
            exit 1
            ;;

    esac

    current_state="$next_state"

done

echo
echo "Program terminated."
