section .data

    ; Part 1
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    ; Part 2
    numbers     dq 10, 20, 30, 40, 50
    
    ; Memory results
    indirect_result  dq 0
    indexed_result   dq 0
    second_result    dq 0
    third_result     dq 0
    fifth_result     dq 0

    ; Part 4
    bit_a       db 0x3C
    bit_b       db 0x0F

    and_result  db 0
    or_result   db 0
    xor_result  db 0
    not_result  db 0


section .text
global main

main:
    mov rbp, rsp


; PART 1A: GENERAL-PURPOSE REGISTERS

    ; Task 1: Load declared values into registers

    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]

    mov al, [byte_data]

    xor rdx, rdx
    mov dx, [word_data]

task1_done:
    nop
    
    ; PART 1B
    ; RAX, EAX, AX, AH, AL 

    mov rax, 0x123456789ABCDEF0

rax_initial:
    nop

    mov al, 0x55

rax_after_al:
    nop

    mov ax, 0x1122

rax_after_ax:
    nop

    mov eax, 0xAABBCCDD

rax_after_eax:
    nop


    mov rbx, 0x1122334455667788
    mov bl, 0xAA
    mov bx, 0x1234
    mov ebx, 0xAABBCCDD

    mov rcx, 0x1122334455667788
    mov cl, 0xAA
    mov cx, 0x1234
    mov ecx, 0xAABBCCDD

    mov rdx, 0x1122334455667788
    mov dl, 0xAA
    mov dx, 0x1234
    mov edx, 0xAABBCCDD

registers_done:
    nop


; PART 2A: REGISTER AND IMMEDIATE ADDRESSING

    mov rax, rbx

    mov rcx, 100
    mov rdx, 0x1234

addressing_done:
    nop


; PART 2B: MEMORY ADDRESSING

    ; Task 1

    mov rax, [numbers]

direct_addressing_done:
    nop

    ; Task 2.

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

indirect_addressing_done:
    nop

    ; Task 3

    lea rbx, [numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

based_indexed_done:
    nop

    ; Task 4

    lea rbx, [numbers]

    mov rax, [rbx + 1*8]
    mov [second_result], rax

    mov rax, [rbx + 2*8]
    mov [third_result], rax

    mov rax, [rbx + 4*8]
    mov [fifth_result], rax

memory_addressing_done:
    nop

    ; PART 3: PROCESSOR FLAGS

    ; Zero Flag

    mov rax, 25
    sub rax, 25

zero_flag_done:
    nop

    ; Carry Flag and Sign Flag

    mov ax, 3
    sub ax, 5

carry_sign_done:
    nop


    ; Overflow Flag
  
    mov al, 127
    add al, 1

overflow_done:
    nop


; PART 4: BITWISE OPERATIONS

    ; AND

    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

and_done:
    nop

    ; OR

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

or_done:
    nop

    ; XOR

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

xor_done:
    nop

    ; NOT

    mov al, [bit_a]
    not al
    mov [not_result], al

not_done:
    nop

program_end:
    ret
