## Comparing Values

- In x86 assembly, comparisons are done with the `cmp` instruction. 
- `cmp` compares two values by subtracting the second operand from the first. 
- Crucially, `cmp` doesn't store the result of the subtraction anywhere you can see directly. Instead, it updates the CPU's internal flags based on what the result looked like.
- If the result of the subtraction was zero (meaning the two values were equal), `ZF` is set to 1.

- We can't directly mov the flags into a register. Instead, x86 provides a family of "set on condition" instructions that write a 0 or 1 to a byte-sized destination based on the current flags.

The one we'll use here is setz ("Set if Zero"):
```asm
setz dil
```
This checks the Zero Flag and:
	- If ZF = 1 (the values were equal, i.e., the subtraction result was zero), it writes 1 to dil.
	- If ZF = 0 (the values were not equal), it writes 0 to dil.

- There's also a complementary instruction, setnz ("Set if Not Zero"), which does the opposite.

- The setz instruction, however, only writes a single byte (8 bits). Luckily, you can access smaller portions of the full 64-bit registers.
	- `rdi` is the full 64 bits
    - `dil` is just the lowest 8 bits --- the low byte of `rdi`

When you write setz dil, you're putting a 0 or 1 into just the lowest byte of rdi, leaving the upper bytes unchanged. rdi is the value passed to the exit system call, but Linux reports only that value's low 8 bits as the process's exit status. That is why changing only dil is enough here: the visible status becomes 1 (equal!) or 0 (not equal!), regardless of the upper bytes of rdi.

- `cmp`: it can compare a register with an immediate (`cmp rdi, 42`) or even a memory location with an immediate (`cmp QWORD PTR [rsp], 42`). But it cannot compare two memory locations at once --- at most one operand can be a memory dereference.

## Conditional Control Flow

- Conditional jumps
	you can tell the CPU to jump to a different part of your code based on the outcome of the `cmp`. The most useful conditional jump for our purposes is `jne` (Jump if Not Equal):

```asm
cmp BYTE PTR [rax], 'p'
jne fail
```

- Under the hood, `jne` checks the Zero Flag (ZF) that `cmp` set: `jne` jumps when ZF = 0 (meaning the subtraction result was non-zero, i.e., the values differed). There's also je (Jump if Equal), which does the opposite: it jumps when the values are equal.

- But what is `fail`? It's a label --- a name you give to a location in your code. Labels don't generate any machine instructions; they just mark a spot that jump instructions can refer to. You define a label by writing its name followed by a colon:

```asm
fail:
  mov rdi, 1
  mov rax, 60
  syscall
```

- The assembler resolves the label to an address, so `jne fail` becomes something like `jne <address>` in the actual machine code. You can name labels almost anything (fail, error, done, loop, etc.), but the name should describe what happens at that location.

- With conditional jumps, your programs can now have two different paths of execution:
```asm
main:
  [load and compare]
  jne fail          ← jump to fail if NOT equal

success:
  mov rdi, 0
  mov rax, 60
  syscall

fail:
  mov rdi, 1
  mov rax, 60
  syscall
```

