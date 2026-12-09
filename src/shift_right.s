// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    cmp x1, x2
    b.hs done

    sub x3, x2, #1 // counter

    loop:
        ldr x4, [x0, x3, lsl #3] // load value from memory
        add x5, x3, #1 // add 1 to current index
        str x4, [x0, x5, lsl #3] // store into memory

        cmp x3, x1 // compare current index with stop index
        b.eq done

        sub x3, x3, #1 // subtract 2 from current index

        b loop

    done:
        ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits
