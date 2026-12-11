```
mov BYTE PTR [rsp], '/'
mov BYTE PTR [rsp+1], 'f'
mov BYTE PTR [rsp+2], 'l'
mov BYTE PTR [rsp+3], 'a'
mov BYTE PTR [rsp+4], 'g'
mov BYTE PTR [rsp+5], 0
```

- BYTE PTR: When you write to a memory address like [rsp] using an immediate value (a number or character), the CPU doesn't know how many bytes you intend to write --- one? two? eight? BYTE PTR is a size directive that tells the assembler "I mean exactly one byte." Without it, the assembler won't know what you want and will refuse to assemble the instruction.
- Single quotes: In assembly, a single-quoted character like 'f' represents that character's one-byte ASCII value. So 'f' is just a convenient way of writing 0x66, and '/' is 0x2f.
- The null byte: The last byte we write is 0 --- a special null byte. This is how Linux knows where a string ends: it reads bytes starting from the pointer you give it and stops when it hits a 0 byte. Without it, open would keep reading past "flag" into whatever else is on the stack, and you'd be trying to open a file with a nonsense name!


- Assembly can also contain bytes that are not meant to execute. 
- For example, if you put those bytes after your final exit syscall, the CPU will stop before it reaches them. 
- The bytes will still live in your program's memory, but will not crash your program by being interpreted as instructions.

For strings, the assembler gives you a convenient directive to specify these bytes:
```asm
_start:
    ...
    mov rax, 60
    syscall           // exit!
path:
    .asciz "/flag"    // never executed, but still there!
```

- The `.asciz` directive emits the bytes of the string along with the terminating zero byte that Linux expects at the end of a filename. 
- The `path:` label marks where those bytes start.


- On 64-bit x86, the instruction pointer (rip) is a register that always contains the address of the next instruction your CPU will execute.
- 64-bit x86 does allow you to use addresses relative to rip for memory reads and writes.
- That instruction is load effective address (the word effective here refers to the CPU figuring out all the calculations it needs to do, such as adding an offset to the instruction pointer in this case).

```asm
_start:
    ...
    lea rdi, [rip+path]
    ...
path:
    .asciz "/flag"
```

- This puts the address of the "/flag" string into rdi, rather than loading the contents of the string into rdi. Think of path as the address where the first byte of "/flag\0" lives: mov copies bytes from there, while lea copies the address so the kernel can walk those bytes until the null byte.
- Though we write [rip+path] above, what actually gets added to rip is the delta in addresses between rip (which, again, is pointing to the instruction after lea) and the "/flag" string.
