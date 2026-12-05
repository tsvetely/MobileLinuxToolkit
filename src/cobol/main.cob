       >>SOURCE FORMAT FREE

identification division.
program-id. mobile-linux-toolkit.

data division.
working-storage section.

01 current-state pic 9 value 1.
01 next-state pic 9 value 1.

78 ST-INPUT value 1.
78 ST-VALIDATE value 2.
78 ST-COMPUTE value 3.
78 ST-REPORT value 4.
78 ST-REPEAT value 5.
78 ST-EXIT value 6.

01 input-buffer pic x(256).
01 repeat-choice pic x(256).
01 iterations binary-long unsigned.
01 total binary-double unsigned.
01 expected-result binary-double unsigned.
01 input-length binary-long unsigned.
01 input-index binary-long unsigned.
01 valid-input pic 9.
01 validation-status pic x(4).

01 start-time pic x(21).
01 end-time pic x(21).
01 start-us binary-double signed.
01 end-us binary-double signed.
01 elapsed-us binary-double signed.

01 display-iterations pic Z(9)9.
01 display-total pic Z(19)9.
01 display-expected pic Z(19)9.
01 display-elapsed pic -(18)9.

procedure division.

    display "================================"
    display " MobileLinuxToolkit"
    display " COBOL Implementation"
    display " Version 0.1.0"
    display "================================"

    perform until current-state = ST-EXIT

        evaluate current-state

            when ST-INPUT
                perform handle-input

            when ST-VALIDATE
                perform handle-validation

            when ST-COMPUTE
                perform handle-computation

            when ST-REPORT
                perform handle-report

            when ST-REPEAT
                perform handle-repeat

            when other
                display "ERROR: Unknown state."
                move 1 to return-code
                stop run

        end-evaluate

        move next-state to current-state

    end-perform

    display space
    display "Program terminated."

    move 0 to return-code
    stop run.

handle-input.

    display space
    display "Enter iterations (1-1000000): "
        with no advancing

    move spaces to input-buffer

    accept input-buffer
        on exception
            move ST-EXIT to next-state
            exit paragraph
    end-accept

    move ST-VALIDATE to next-state.

handle-validation.

    compute input-length =
        function length(
            function trim(input-buffer trailing))

    move 1 to valid-input

    if input-length = 0 or input-length > 7
        move 0 to valid-input
    else
        perform varying input-index from 1 by 1
            until input-index > input-length

            if input-buffer(input-index:1)
                is not numeric
                move 0 to valid-input
            end-if

        end-perform
    end-if

    if valid-input = 0
        display "ERROR: Invalid input."
        move ST-INPUT to next-state
        exit paragraph
    end-if

    compute iterations =
        function numval(input-buffer)

    if iterations < 1 or iterations > 1000000
        display "ERROR: Value out of range."
        move ST-INPUT to next-state
    else
        move ST-COMPUTE to next-state
    end-if.

handle-computation.

    move function current-date to start-time

    call "compute-kernel"
        using iterations total

    move function current-date to end-time

    compute start-us =
        function numval(start-time(9:2))
            * 3600000000
        + function numval(start-time(11:2))
            * 60000000
        + function numval(start-time(13:2))
            * 1000000
        + function numval(start-time(15:2))
            * 10000

    compute end-us =
        function numval(end-time(9:2))
            * 3600000000
        + function numval(end-time(11:2))
            * 60000000
        + function numval(end-time(13:2))
            * 1000000
        + function numval(end-time(15:2))
            * 10000

    compute elapsed-us = end-us - start-us

    move ST-REPORT to next-state.

handle-report.

    compute expected-result =
        iterations * (iterations - 1) / 2

    if total = expected-result
        move "PASS" to validation-status
    else
        move "FAIL" to validation-status
    end-if

    move iterations to display-iterations
    move total to display-total
    move expected-result to display-expected
    move elapsed-us to display-elapsed

    display space
    display "=== COMPUTATION RESULT ==="

    display "Iterations: "
        function trim(display-iterations)

    display "Computed sum: "
        function trim(display-total)

    display "Expected sum: "
        function trim(display-expected)

    display "Execution time: "
        function trim(display-elapsed) " us"

    display "Validation: " validation-status

    if elapsed-us < 0
        display "WARNING: Invalid timing measurement."
    end-if

    move ST-REPEAT to next-state.

handle-repeat.

    display space
    display "Repeat? (y/n): "
        with no advancing

    move spaces to repeat-choice

    accept repeat-choice
        on exception
            move ST-EXIT to next-state
            exit paragraph
    end-accept

    evaluate repeat-choice

        when "y"
        when "Y"
            move ST-INPUT to next-state

        when "n"
        when "N"
            move ST-EXIT to next-state

        when other
            display "ERROR: Enter y or n."
            move ST-REPEAT to next-state

    end-evaluate.

end program mobile-linux-toolkit.
