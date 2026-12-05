       >>SOURCE FORMAT FREE

identification division.
program-id. test-kernel.

data division.
working-storage section.
01 iterations binary-long unsigned.
01 total binary-double unsigned.
01 expected-result binary-double unsigned.
01 failures binary-long unsigned value 0.

procedure division.

    move 1 to iterations
    perform validate-kernel

    move 2 to iterations
    perform validate-kernel

    move 5 to iterations
    perform validate-kernel

    move 10 to iterations
    perform validate-kernel

    move 100 to iterations
    perform validate-kernel

    move 1000 to iterations
    perform validate-kernel

    move 10000 to iterations
    perform validate-kernel

    move 100000 to iterations
    perform validate-kernel

    move 1000000 to iterations
    perform validate-kernel

    display "Failed tests: " failures

    if failures = 0
        display "All COBOL kernel tests passed."
        move 0 to return-code
    else
        move 1 to return-code
    end-if

    stop run.

validate-kernel.

    call "compute-kernel"
        using iterations total

    compute expected-result =
        iterations * (iterations - 1) / 2

    if total = expected-result
        display "PASS N=" iterations
                " Result=" total
    else
        display "FAIL N=" iterations
                " Result=" total
                " Expected=" expected-result
        add 1 to failures
    end-if.

end program test-kernel.
