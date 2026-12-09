```asm
mov rdi, 31337    ; move a value into a register
mov rdi, [31337]  ; to access the memory contents at memory address 31337
```

```asm
mov rdi, [rax]    ; dereferencing the pointer. we dereference rax to load the data it points to (the value 42 at address 133700) into rdi
mov rdi, [rdi]    ; valid
```

```asm
mov rax, [rdi+1]  ; dereferencing with offsets
```

A scenario where we store the value 133700 at the address 123400, and store the value 42 at the address 133700. Consider the following instructions:

```asm
mov rdi, 123400    ; after this, rdi becomes 123400
mov rdi, [rdi]     ; after this, rdi becomes the value stored at 123400 (which is 133700)
mov rax, [rdi]     ; here we dereference rdi, reading 42 into rax!
```

