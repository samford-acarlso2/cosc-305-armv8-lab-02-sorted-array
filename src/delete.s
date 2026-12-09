// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    stp x19, x20, [sp, #-48]! // create registers
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]

    mov x19, x0    // array pointer
    mov x20, x1    // length
    mov x21, x2    // value to delete

    mov x0, x19 // set up variables for find_position
    mov x1, x20
    mov x2, x21
    bl find_position

    mov x22, x0 // save position index

    cmp x22, x20
    b.hs missing        // value not in array

    ldr x4, [x19, x22, lsl #3]
    cmp x4, x21
    b.ne missing

    mov x0, x19
    add x1, x22, #1
    mov x2, x20
    bl shift_left

    sub x0, x20, #1
    b done

    missing:
        mov x0, #-1
        b done

done:
    ldp x23, x30, [sp, #32] // remove registers
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret

.size delete, .-delete
.section .note.GNU-stack,"",@progbits
