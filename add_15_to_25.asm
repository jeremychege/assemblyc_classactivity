; NASM x86-64 Assembly
; Program: Add numbers from 15 to 25 using a loop
; Expected Result: 15+16+17+18+19+20+21+22+23+24+25 = 220

section .data
    result_msg db "Sum from 15 to 25 = ", 0
    result_len equ $ - result_msg
    newline db 10
    
section .bss
    sum resq 1
    buffer resb 20
    
section .text
    global _start

_start:
    mov rcx, 15         ; Start counter at 15
    mov rax, 0          ; Initialize sum to 0
    
add_loop:
    add rax, rcx        ; Add current number to sum
    inc rcx             ; Increment counter (15, 16, 17, ...)
    cmp rcx, 26         ; Compare with 26
    jl add_loop         ; Jump if less than 26 (continue loop)
    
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
;nasm -f elf64 add_15_to_25.asm -o add_15_to_25.o
;ld add_15_to_25.o -o add_15_to_25
;./add_15_to_25
;
; Output: Sum from 15 to 25 = 220