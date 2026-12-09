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

