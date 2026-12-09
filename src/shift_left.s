// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function
shift_left:
    cmp x1, x2
    b.hs done

    mov x3, x1 // counter

    loop:
        ldr x4, [x0, x3, lsl #3] // load value from memory
        sub x5, x3, #1 // add 1 to current index
        str x4, [x0, x5, lsl #3] // store into memory

        add x3, x3, #1 // increment counter
        cmp x3, x2 // compare to end index
        b.lo loop

    done:
        ret
.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits
