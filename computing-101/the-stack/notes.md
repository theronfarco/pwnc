- The stack is a region of allocated memory used as scratch space for your program, and the register rsp (the Stack Pointer) points to the top of it.
- when a program starts, rsp points to data that represents the number of command-line arguments passed to the program (including the program name itself).

```asm
mov rdi, [rsp]    ; rdi = argument count
```

- [rsp+8] reads the 8-byte value right after [rsp], [rsp+16] reads the next one after that, and so on.
- In general, [rsp+N] reads memory at the address rsp+N.
- Values on the stack, such as numbers or memory addresses, tend to be 8 bytes (64 bits) wide, so consecutive values are 8 bytes apart.
- But this is mostly convention: in reality, the stack, like any other region of memory, is a contiguous region of individual bytes.

