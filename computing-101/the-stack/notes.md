- The stack is a region of allocated memory used as scratch space for your program, and the register rsp (the Stack Pointer) points to the top of it.
- when a program starts, rsp points to data that represents the number of command-line arguments passed to the program (including the program name itself).

```asm
mov rdi, [rsp]    ; rdi = argument count
```
