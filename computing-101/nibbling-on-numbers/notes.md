- Computers store data as bytes, which are made of bits.
- The registers you're used to so far, such as rax, are 64 bits wide, meaning that they can hold values from 0 (all 0 bits) to 2^64-1 (all 1 bits).

## Negative Numbers:


2's Complement:
- The top bit is still the sign. 
- If it's 0 the value is positive and its signed and unsigned readings are identical.
- if it's 1 it's negative, and the signed value is the unsigned value minus 2**8 (= 256)

```text
Value 1 of 4:  01011011
  The top bit is clear, so it's positive (both readings agree).
  What number is it? > 91
  Correct!

Value 2 of 4:  10000001
  The top bit is set, so it's negative.
  As an UNSIGNED number, what is it? > 129
  Correct!
  As a SIGNED (two's complement) number, what is it? > -127
  Correct!

Value 3 of 4:  11110100
  The top bit is set, so it's negative.
  As an UNSIGNED number, what is it? > 244
  Correct!
  As a SIGNED (two's complement) number, what is it? > -12
  Correct!

Value 4 of 4:  00001000
  The top bit is clear, so it's positive (both readings agree).
  What number is it? > 8
  Correct!
```

## Negative Numbers (16-bit)


- A 16-bit value can be as big as 2^16-1 when unsigned (65535).
- But if you interpret that binary value (1111111111111111) as a signed integer, you will get -1.
- To interpret 1000000000000000 (unsigned 32768) as signed, you must subtract 65536 from it, resulting in -32768.
- -32768 is the smallest signed value that can be expressed in 16 bits (with the largest signed value, 0111111111111111 being 32767).

```bash
% python3
Python 3.13.1 (main, Dec 27 2025, 02:57:32) [GCC 11.4.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> 0b1001111101011100
40796
>>> 40796 - 65536
-24740
>>> exit
%
```

```text
Value 1 of 2:  10001010 00110111
  The top bit is set, so it's negative.
  As an UNSIGNED number, what is it? > 35383
  Correct!
  As a SIGNED (two's complement) number, what is it? > -30153
  Correct!

Value 2 of 2:  00000100 11011001
  The top bit is clear, so it's positive (both readings agree).
  What number is it? > 1241
  Correct!
```

## Negative Numbers (32-bit)


- 4 bytes, 32 bits
- convert the binary as unsigned first, then subtract 2**32 if the top bit is set.
- The maximum unsigned value of this, 11111111 11111111 11111111 11111111, is 2**32-1, or 4,294,967,295.
- The maximum signed value, 01111111 11111111 11111111 11111111, is 2**31-1, which is 2,147,483,647, and the minimum signed value, 10000000 00000000 00000000 00000000, is -2**31, which is -2,147,483,648.

```text
Value 1 of 2:  01111100 00100111 00100111 01110000
  The top bit is clear, so it's positive (both readings agree).
  What number is it? > 2082940784
  Correct!

Value 2 of 2:  10101111 10101110 00100010 00101111
  The top bit is set, so it's negative.
  As an UNSIGNED number, what is it? > 2947424815
  Correct!
  As a SIGNED (two's complement) number, what is it? > -1347542481
  Correct!
```

## Encoding Negatives


- For a zero-or-positive number, that's just its plain binary, padded with leading zeros to fill the byte. 
- For a negative number, recall the rule from the very first level - the n-bit two's-complement pattern of a negative value is the same bits as the unsigned number (value + 2^n). 

In a byte (8 bits), that means adding 256:

```
  -5   ->   -5 + 256 = 251   ->   11111011
  42   ->                         00101010
```

```text
Number 1 of 4:  118
  as 8-bit two's-complement binary > 01110110
  Correct!

Number 2 of 4:  -14
  as 8-bit two's-complement binary > 11110010
  Correct!

Number 3 of 4:  -93
  as 8-bit two's-complement binary > 10100011
  Correct!

Number 4 of 4:  66
  as 8-bit two's-complement binary > 01000010
  Correct!
```

```python
>>> bin(118)
'0b1110110'
>>> bin(14)
'0b1110'
>>> 0b11110001 + 0b00000001
242
>>> bin(242)
'0b11110010'
>>> bin(93)
'0b1011101'
>>> 0b10100010 + 0b00000001
163
>>> bin(163)
'0b10100011'
>>> bin(66)
'0b1000010'
>>> 
```

## Binary and Hex Encoding


- A single hex digit is exactly 4 bits, so a byte - 8 bits - is just two hex digits.
- To turn a byte from binary into hex, split its 8 bits into two groups of 4 and look each group up:

```
11100011     the byte, in binary
1110 0011    the byte, in binary, split into two groups of 4 bits
 e    3      each group of 4 bits -> one hex digit
->  0xe3     the hex!
```

```
Value 1 of 3 (in binary):  11101011
  the same value in hexadecimal > eb
  Correct!

Value 2 of 3 (in binary):  01000011
  the same value in hexadecimal > 43
  Correct!

Value 3 of 3 (in binary):  00101101
  the same value in hexadecimal > 2d
  Correct!
```

```python
>>> hex(0b11101011)
'0xeb'
>>> hex(0b01000011)
'0x43'
>>> hex(0b00101101)
'0x2d'
```

## More Hex


- One hex digit, is called a nibble, but this is not used when specifying data. We almost always work with data on the byte level, not less.

```
1110 0011   0101 1010   1001 0000
 e    3      5    a      9    0
-> 0xe35a90
```

```
Value 1 of 2 (in binary):  10001110 10100010 10001110
  the same value in hexadecimal > 8ea28e
  Correct!

Value 2 of 2 (in binary):  01010001 00111000 11010111
  the same value in hexadecimal > 5138d7
  Correct!
```

```python
>>> hex(0b100011101010001010001110)
'0x8ea28e'
>>> hex(0b010100010011100011010111)
'0x5138d7'
>>> 
```

## Decoding Hex


- Each hex digit becomes its 4 bits, written out in order.
- Since a byte is two hex digits, decoding one byte means expanding two hex digits into 8 bits.

```
0x   0      a
     0000   1010
->   00001010
```

```
Value 1 of 3 (in hexadecimal):  8e
  the same value in binary > 10001110
  Correct!

Value 2 of 3 (in hexadecimal):  7e
  the same value in binary > 01111110
  Correct!

Value 3 of 3 (in hexadecimal):  2a
  the same value in binary > 00101010
  Correct!
```

```python
>>> bin(0x8e)
'0b10001110'
>>> bin(0x7e)
'0b1111110'
>>> bin(0x2a)
'0b101010'
>>> 
```

## Mixed Conversions


```
SOURCE Value 1 of 4:  -32    [signed decimal]
  CONVERT THE SOURCE VALUE TO HEX (two hex digits) > e0
  Correct!
  CONVERT THE SOURCE VALUE TO BINARY (8-bit binary) > 11100000
  Correct!
  CONVERT THE SOURCE VALUE TO UNSIGNED DECIMAL (an unsigned decimal number) > 224
  Correct!

SOURCE Value 2 of 4:  10101010    [binary]
  CONVERT THE SOURCE VALUE TO UNSIGNED DECIMAL (an unsigned decimal number) > 170
  Correct!
  CONVERT THE SOURCE VALUE TO SIGNED DECIMAL (a signed (two's-complement) decimal number) > -86
  Correct!
  CONVERT THE SOURCE VALUE TO HEX (two hex digits) > aa
  Correct!

SOURCE Value 3 of 4:  a2    [hex]
  CONVERT THE SOURCE VALUE TO SIGNED DECIMAL (a signed (two's-complement) decimal number) > -94
  Correct!
  CONVERT THE SOURCE VALUE TO UNSIGNED DECIMAL (an unsigned decimal number) > 162
  Correct!
  CONVERT THE SOURCE VALUE TO BINARY (8-bit binary) > 10100010
  Correct!

SOURCE Value 4 of 4:  227    [unsigned decimal]
  CONVERT THE SOURCE VALUE TO HEX (two hex digits) > e3
  Correct!
  CONVERT THE SOURCE VALUE TO SIGNED DECIMAL (a signed (two's-complement) decimal number) > -29
  Correct!
  CONVERT THE SOURCE VALUE TO BINARY (8-bit binary) > 11100011
  Correct!
```

```python
>>> bin(32)
'0b100000'
>>> 0b11011111 + 0b00000001
224
>>> bin(224)
'0b11100000'
>>> hex(0b11100000)
'0xe0'
>>> 0b00011111 + 0b00000001
32
>>> bin(32)
'0b100000'
>>> 0b10101010
170
>>> 0b01010101 + 0b00000001
86
>>> hex(0b10101010)
'0xaa'
>>> 0xa2
162
>>> bin(0xa2)
'0b10100010'
>>> 0b10100010
162
>>> 0b01011101 + 0b00000001
94
>>> hex(227)
'0xe3'
>>> bin(227)
'0b11100011'
>>> 0b00011100 + 0b00000001
29
>>> 
```

