## A. Overview

This project is an x86-64 Assembly program developed using NASM and SASM. Its purpose is to demonstrate how processor registers, memory addressing modes, processor flags, and bitwise operations work.

The program explores different types of registers, performs arithmetic and logical operations, accesses array elements using different addressing modes, and examines processor flags through the SASM debugger.

## B. Register Operations

### 1. General-Purpose Registers

The program uses the following general-purpose registers:

| Register | Purpose |
|---|---|
| RAX | Accumulator register |
| RBX | Base register |
| RCX | Counter register |
| RDX | Data register |

The program loads different values into these registers:

- RAX = 100
- RBX = 250
- RCX = 500
- AL = 0x3A
- DX = 0x1234

### 2. Register Relationships

In x86-64 architecture, smaller registers are parts of larger registers.

| 64-bit | 32-bit | 16-bit | High 8-bit | Low 8-bit |
|---|---|---|---|---|
| RAX | EAX | AX | AH | AL |
| RBX | EBX | BX | BH | BL |
| RCX | ECX | CX | CH | CL |
| RDX | EDX | DX | DH | DL |

The program demonstrates how changing smaller parts of a register affects the complete register.

For example:
- Writing to AL changes only the lowest 8 bits of RAX.
- Writing to AX changes the lowest 16 bits of RAX.
- Writing to EAX changes the lowest 32 bits and clears the upper 32 bits of RAX.

The following values were used to test these relationships:

- Initial RAX: `0x123456789ABCDEF0`
- After AL = `0x55`
- After AX = `0x1122`
- After EAX = `0xAABBCCDD`

### 3. Special Registers

Special registers control or describe different aspects of processor operation.

| Register | Description |
|---|---|
| RIP | Contains the address of the next instruction |
| RFLAGS | Stores processor status flags |
| RSP | Points to the top of the stack |
| RBP | Commonly used as a stack frame base |
| CS | Code segment register |
| DS | Data segment register |
| SS | Stack segment register |
| ES | Extra segment register |

Unlike general-purpose registers, special registers have specific purposes related to processor execution and memory management.

RIP, RSP and RFLAGS were observed using the SASM debugger. Segment registers were studied conceptually.

## C. Memory Addressing Modes

The program demonstrates different ways of accessing data in memory.

### 1. Register Addressing

Moves data directly between registers.

Example:

```asm
mov rax, rbx
```

### 2. Immediate Addressing

Loads a constant value directly into a register.

```asm
mov rcx, 100
mov rdx, 0x1234
```

### 3. Direct Addressing

Accesses a value using its variable name.

```asm
mov rax, [numbers]
```

### 4. Indirect Addressing

Uses a register containing a memory address to access data.

```asm
lea rbx, [numbers]
mov rax, [rbx]
mov [indirect_result], rax
```

### 5. Based-Indexed Addressing

Uses a base register and an index register to calculate the memory address.

```asm
lea rbx, [numbers]
mov rcx, 2
mov rax, [rbx + rcx*8]
mov [indexed_result], rax
```

### 6. Displacement and Indexed Addressing

The program accesses different array elements using offsets.

The array contains:

```asm
numbers dq 10, 20, 30, 40, 50
```

Expected results:

| Element | Index | Value |
|---|---:|---:|
| First | 0 | 10 |
| Second | 1 | 20 |
| Third | 2 | 30 |
| Fifth | 4 | 50 |

Each element occupies 8 bytes because it is declared using `dq`.

The effective address is calculated using:

**Base Address + Index × Scale + Displacement**

## D. Processor Flags

Processor flags represent the status of the results produced by arithmetic and logical instructions.

The program demonstrates four important flags:

| Flag | Full Name | Description |
|---|---|---|
| ZF | Zero Flag | Set when the result is zero |
| CF | Carry Flag | Indicates an unsigned carry or borrow |
| SF | Sign Flag | Represents the sign of the result |
| OF | Overflow Flag | Indicates signed arithmetic overflow |

### Experiments and Results

**1. Zero Flag**

```asm
mov rax, 25
sub rax, 25
```

Result: 0

**2. Carry and Sign Flags**

```asm
mov ax, 3
sub ax, 5
```

Result: `0xFFFE`

**3. Overflow Flag**

```asm
mov al, 127
add al, 1
```

Result: `0x80`

### Expected Flag Values

| Experiment | ZF | CF | SF | OF |
|---|---:|---:|---:|---:|
| 25 - 25 | 1 | 0 | 0 | 0 |
| 3 - 5 | 0 | 1 | 1 | 0 |
| 127 + 1 | 0 | 0 | 1 | 1 |

The processor flags were inspected using the RFLAGS register in the SASM debugger.

## E. Bitwise Operations

Bitwise operations perform logical operations on individual bits.

The program uses two 8-bit variables:

```asm
bit_a db 0x3C
bit_b db 0x0F
```

Their binary representations are:

```text
bit_a = 00111100
bit_b = 00001111
```

### 1. AND

AND produces 1 only when both corresponding bits are 1.

```text
00111100
00001111
--------
00001100
```

Result: `0x0C`

### 2. OR

OR produces 1 when at least one corresponding bit is 1.

```text
00111100
00001111
--------
00111111
```

Result: `0x3F`

### 3. XOR

XOR produces 1 when the corresponding bits are different.

```text
00111100
00001111
--------
00110011
```

Result: `0x33`

### 4. NOT

NOT reverses every bit.

```text
00111100
--------
11000011
```

Result: `0xC3`

### Final Results

| Operation | Hexadecimal Result | Binary Result |
|---|---|---|
| AND | 0x0C | 00001100 |
| OR | 0x3F | 00111111 |
| XOR | 0x33 | 00110011 |
| NOT | 0xC3 | 11000011 |

All results are stored in separate memory variables.

## F. Environment and Execution

### Development Environment

| Component | Used |
|---|---|
| Programming Language | Assembly (NASM syntax) |
| Architecture | x86-64 |
| Assembler | NASM |
| IDE and Debugger | SASM |
| Operating System | Windows |

### Source File

```text
src/register_analyzer.asm
```

### Running the Program

1. Open SASM.
2. Select the x86-64 architecture.
3. Open `register_analyzer.asm`.
4. Assemble and run the program.
5. Use the debugger to inspect registers, memory locations and processor flags.
6. Set breakpoints after important instructions to examine the results.

### Screenshot Documentation

Verification screenshots are stored in the following directories:

```text
docs/screenshots/
├── registers/
├── memory/
├── flags/
└── bitwise/
```

These screenshots demonstrate the program's execution and the results observed in the SASM debugger.

## G. Reflection

During this assignment, I learned more about the x86-64 architecture and how assembly language interacts with processor registers and memory. I understood the relationship between 64-bit registers and their smaller parts, as well as how writing to different register sizes affects their values.

I also learned how different memory addressing modes work and how processor flags change after arithmetic operations. Working with bitwise operations helped me understand how individual bits can be manipulated. Using the SASM debugger was especially useful because I could observe registers, memory locations and flags while the program was running.

Overall, this assignment improved my understanding of low-level programming and gave me practical experience with NASM assembly language and debugging.
