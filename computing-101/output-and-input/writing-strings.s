.intel_syntax noprefix
.global _start

_start:
        mov rsi, [rsp + 16]
        mov rdi, 1
        mov rdx, 64
        mov rax, 1
        syscall

        mov rdi, 42
        mov rax, 60
        syscall

