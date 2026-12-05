       >>SOURCE FORMAT FREE

identification division.
program-id. compute-kernel.

data division.
working-storage section.
01 counter binary-long unsigned.

linkage section.
01 iterations binary-long unsigned.
01 total binary-double unsigned.

procedure division using iterations total.

    move 0 to total

    perform varying counter from 0 by 1
        until counter >= iterations
        add counter to total
    end-perform

    goback.

end program compute-kernel.
