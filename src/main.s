// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    // load arguments
    adr x0, demo_array

    adr x4, demo_length
    ldr x1, [x4]

    adr x5, demo_capacity
    ldr x2, [x5]

    mov x3, #5

    // run insert 5 procedure
    bl insert

    // update demo length
    adr x4, demo_length
    str x0, [x4]

    // reload arguments
    adr x0, demo_array

    adr x4, demo_length
    ldr x1, [x4]

    mov x2, #0

    // delete 0 from array
    bl delete

    // update array length
    adr x4, demo_length
    str x0, [x4]


    done:
        ldp x29, x30, [sp], #16
        mov x0, #0
        ret


.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
