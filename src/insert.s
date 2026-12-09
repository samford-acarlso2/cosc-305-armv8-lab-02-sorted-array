// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    stp x19, x20, [sp, #-48]! // create registers
    stp x21, x22, [sp, #16]
    stp x23, x30, [sp, #32]

    mov x19, x0    // array pointer
    mov x20, x1    // length
    mov x21, x2    // capacity
    mov x22, x3    // value to insert

    mov x0, x19 // set up variables for find_position
    mov x1, x20
    mov x2, x22
    bl find_position

    mov x23, x0 // save position index

    cmp x23, x20
    b.hs checkCapacity        // skip duplicat check

    ldr x4, [x19, x23, lsl #3]
    cmp x4, x22
    b.eq duplicate  // call duplicate branch



    checkCapacity:
        cmp x20, x21
        b.eq full

        mov x0, x19 // set arguments for shift_right
        mov x1, x23
        mov x2, x20
        bl shift_right


        str x22, [x19, x23, lsl #3] // insert value


        add x0, x20, #1 // update length
        b done

    duplicate:
        mov x0, #-1
        b done

    full:
        mov x0, #-2
        b done

done:
    ldp x23, x30, [sp, #32] // remove registers
    ldp x21, x22, [sp, #16]
    ldp x19, x20, [sp], #48
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
