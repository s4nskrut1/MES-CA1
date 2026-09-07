# MES — 8051 Assembly Lab

> A compact collection of 8051 microcontroller assembly programs focused on arithmetic, comparison, addressing modes, bitwise operations, register exchange, and memory processing.

<p align="center">
  <img src="https://skillicons.dev/icons?i=assembly" alt="Assembly" />
</p>

---

## At a glance

This repository contains **six 8051 Assembly programs** developed as part of the MES coursework. Each file targets a specific low-level operation or programming concept.

```text
MES
│
├── Arithmetic
│   └── Multiplication + addition
│
├── Comparison
│   └── Register/value comparison
│
├── Addressing
│   ├── Direct addressing
│   └── Indirect addressing
│
├── Bit Operations
│   └── ORL + accumulator manipulation
│
└── Memory Processing
    └── Filtering + zero filling
```

---

## Program index

| File | Focus | Concepts |
|---|---|---|
| `MES1_1025.asm` | Arithmetic | `MUL AB`, `ADD`, immediate values |
| `MES2_1025.asm` | Comparison | registers, loops, conditional jumps |
| `MES3a_1025.asm` | Memory access | direct addressing |
| `MES3b_1025.asm` | Memory access | indirect addressing, `@R0` |
| `MES4_1025.asm` | Bit manipulation | `ORL`, `XCH`, accumulator operations |
| `MES5_1025.asm` | Memory processing | scanning, filtering, indirect access, loops |

---

## 01 / Arithmetic

`MES1_1025.asm` demonstrates basic arithmetic using the accumulator and register `B`: two immediate values are multiplied and the result is then incremented using `ADD`. citeturn219file0

```asm
MOV A, #10
MOV B, #100
MUL AB
ADD A, #25
```

**Concepts:** immediate addressing · accumulator · `MUL AB` · `ADD`

---

## 02 / Comparison & Control Flow

`MES2_1025.asm` implements a comparison routine using registers, repeated decrementing, conditional jumps, and distinct result codes for greater-than, less-than, and equality cases. citeturn220file0

```text
COMPARE
   │
   ├── A reaches 0 → check B
   ├── B reaches 0 → A is greater
   └── otherwise → decrement both and repeat
```

**Concepts:** register operations · loops · `JZ` · `SJMP` · `CJNE`-style control logic

---

## 03 / Addressing Modes

The two `MES3` programs demonstrate different ways of accessing memory.

- `MES3a_1025.asm` uses direct memory locations such as `30H` and `40H`. citeturn221file0
- `MES3b_1025.asm` uses register-indirect addressing through `R0` and the `@R0` notation. citeturn222file0

This pair is useful for seeing the difference between **addressing a location directly** and **using a register as a pointer**.

---

## 04 / Bit Manipulation & Register Exchange

`MES4_1025.asm` builds accumulator values using `ORL`, stores one result in `B`, constructs another value, and finally exchanges the accumulator and `B` using `XCH`. citeturn223file0

```text
A  ── ORL ──► value 1 ──► B
│
└── ORL ──► value 2
              │
              ▼
             XCH
```

**Concepts:** logical OR · accumulator operations · `ORL` · `XCH`

---

## 05 / Memory Scan & Filtering

`MES5_1025.asm` scans a block of memory, ignores entries containing `FFH`, copies valid values into a destination region, and fills the remaining space with zeros. citeturn224file0

```text
SOURCE MEMORY
     │
     ▼
  scan values
     │
 ┌───┴────┐
 ▼        ▼
valid    FFH
 │        │
 ▼        └── skip
copy
 │
 ▼
DESTINATION
 │
 └── remaining space → 00H
```

**Concepts:** indirect addressing · memory scanning · conditional branching · counters · data filtering

---

## What this lab covers

`8051 Assembly` · `Arithmetic` · `Registers` · `Memory Addressing` · `Indirect Addressing` · `Bitwise Operations` · `Control Flow` · `Memory Processing`

---

## Repository structure

```text
MES-CA1/
├── MES1_1025.asm
├── MES2_1025.asm
├── MES3a_1025.asm
├── MES3b_1025.asm
├── MES4_1025.asm
└── MES5_1025.asm
```

The original filenames are preserved to keep the programs aligned with the coursework submission structure.

---

<p align="center">
  <sub>Microcontroller & Embedded Systems · 8051 Assembly</sub>
</p>
