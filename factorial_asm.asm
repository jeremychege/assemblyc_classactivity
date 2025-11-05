; factorial_asm.asm
; NASM x86-64 Assembly
; Factorial function to be called from C
; Input: rdi (first argument - the number n)
; Output: rax (return value - factorial of n)

section .text
    global factorial_asm

; Iterative version (more efficient, no stack overflow risk)
factorial_asm:
    mov rax, 1          ; Initialize result = 1
    cmp rdi, 1          ; Check if n <= 1
    jle done            ; If n <= 1, return 1
    
    mov rcx, rdi        ; Copy n to rcx (counter)
    
loop_start:
    imul rax, rcx       ; result *= rcx
    dec rcx             ; rcx--
    cmp rcx, 1          ; Check if rcx > 1
    jg loop_start       ; Continue if rcx > 1
    
done:
    ret                 ; Return with result in rax


 

; Compilation:
; nasm -f elf64 factorial_asm.asm -o factorial_asm.o
;
; For Windows:
; nasm -f win64 factorial_asm.asm -o factorial_asm.obj