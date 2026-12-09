// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    mov x5, x0
    mov x0, #0
    mov x3, #0    // memory offset


    loop:
    cmp x0, x1 // compare loop iteration to length of array
    b.ge done

    ldr x4, [x5, x3] // retrieve value at memory
    cmp x4, x2 // compare value at memory to value we are searching for
    b.ge done

    add x3, x3, #8 // add to offset
    add x0, x0, #1 // add 1 to index

    b loop // next iteration

    done:
    ret

.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
