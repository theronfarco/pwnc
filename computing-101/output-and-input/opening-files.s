.intel_syntax noprefix
.global _start

_start:
        mov rax, 2              # open syscall
        mov rdi, [rsp + 16]     # pointer to the filename string in memory
        mov rsi, 0              # default: read-only
        syscall

        mov rdi, rax            # rdi = rax (fd)
        mov rsi, rsp            # buffer
        mov rdx, 128            # count
        mov rax, 0              # read syscall
        syscall

        mov rdi, 1              # rdi = 1 (fd)
        mov rsi, rsp            # buffer
        mov rdx, rax            # rdx = rax (bytes read)
        mov rax, 1              # write syscall
        syscall

        mov rdi, 42             # exit code
        mov rax, 60             # exit syscall
        syscall

