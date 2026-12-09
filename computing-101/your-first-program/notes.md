```asm
.intel_syntax noprefix  ; tells the assembler that you will be using Intel assembly syntax, and specifically the variant of it where you don't have to add extra prefixes to every instruction.
.global _start          ; directs as to make the _start label globally visible at the linker level, instead of just locally visible at the object file level. As ld is the linker, this directive is necessary for the _start label to be seen.
_start:                 ; adds a label called start, pointing to the beginning of your code.
```

```bash
as -o program.o program.s	# Assembling Assembly Code into Object Files
ld -o program program.o		# Linking Object Files into an Executable
```

```bash
./program
echo $?		# $? holds the exit code of the last executed command
```
