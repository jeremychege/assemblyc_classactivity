; NASM x86-64 Assembly
; Program: Add numbers from 25 down to 15 using decrementing loop
; Expected Result: 25+24+23+22+21+20+19+18+17+16+15 = 220

section .data
    result_msg db "Sum from 25 down to 15 = ", 0
    result_len equ $ - result_msg
    newline db 10
    
section .bss
    sum resq 1
    buffer resb 20
    
section .text
    global _start

_start:
    mov rcx, 25         ; Start counter at 25
    mov rax, 0          ; Initialize sum to 0
    
sub_loop:
    add rax, rcx        ; Add current number to sum
    dec rcx             ; Decrement counter (25, 24, 23, ...)
    cmp rcx, 14         ; Compare with 14
    jg sub_loop         ; Jump if greater than 14 (continue loop)
    
    ; Store result in memory
    mov [sum], rax
    
    ; Print result message
    mov rax, 1          ; sys_write
    mov rdi, 1          ; stdout
    mov rsi, result_msg
    mov rdx, result_len
    syscall
    
    ; Convert number to string and print
    mov rax, [sum]
    call print_number
    
    ; Print newline
    mov rax, 1
    mov rdi, 1
    mov rsi, newline
    mov rdx, 1
    syscall
    
    ; Exit program
    mov rax, 60         ; sys_exit
    mov rdi, 0          ; exit code 0
    syscall

; Function to print a number
print_number:
    mov rbx, 10
    mov rcx, 0
    
divide_loop:
    xor rdx, rdx
    div rbx
    add dl, '0'
    push rdx
    inc rcx
    test rax, rax
    jnz divide_loop
    
print_digits:
    pop rax
    mov [buffer], al
    push rcx
    mov rax, 1
    mov rdi, 1
    mov rsi, buffer
    mov rdx, 1
    syscall
    pop rcx
    loop print_digits
    ret

; Compilation and Execution:
; nasm -f elf64 add_25_to_15.asm -o add_25_to_15.o
; ld add_25_to_15.o -o add_25_to_15
; ./add_25_to_15
;
; Output: Sum from 25 down to 15 = 220