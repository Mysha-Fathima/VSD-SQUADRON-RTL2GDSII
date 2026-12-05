<div align="center">

# 🔍 Week 6 · Phase 1 — Block Selection and Analysis

### Which block do I take through the full cycle, and what is inside it?

![Phase](https://img.shields.io/badge/phase-1%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Block](https://img.shields.io/badge/block-clock__div-informational?style=for-the-badge) ![RTL](https://img.shields.io/badge/RTL-214%20lines-lightgrey?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 30 Nov – 1 Dec 2026 · **Block:** `clock_div`
· [Week 6 home](../README.md) · [Phase 2 →](../Phase2-rtl2gds-implementation/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [How I chose the block](#3--how-i-chose-the-block) |
| 4 | [Top module and ports](#4--top-module-and-ports) |
| 5 | [Hierarchy and block diagram](#5--hierarchy-and-block-diagram) |
| 6 | [How the RTL works](#6--how-the-rtl-works) |
| 7 | [Dependent RTL files](#7--dependent-rtl-files) |
| 8 | [Commands used](#8--commands-used) |
| 9 | [Evidence and summary](#9--evidence-and-summary) |

---

## 1 · 🎯 Objective

Choose **one** RTL block from `caravel/verilog/rtl` of the VSDSquadron SoC, study it, and write down its top module, inputs and outputs, internal hierarchy and dependencies.

## 2 · 📊 Results at a glance

| Question | Answer |
|---|---|
| Block chosen | **`clock_div`** (programmable clock divider, `out` = `in` ÷ `N`) |
| File | `caravel/verilog/rtl/clock_div.v` (214 lines, mostly comments) |
| Top module | `clock_div` |
| Submodules | `even` (instance `even_0`), `odd` (instance `odd_0`) |
| Dependency | `defines.v` (macro `CLK_DIV`) |

## 3 · 🧭 How I chose the block

I listed the RTL folder and counted lines.

| Candidate | Lines | Decision |
|---|---|---|
| `timer` | – | ❌ no separate RTL file (inside the generated LiteX core, only `timer_tb.v` testbenches exist) |
| `debug_regs.v` | 44 | ❌ one flat Wishbone module, little hierarchy |
| `user_id_programming.v` | 57 | ❌ almost no logic |
| `xres_buf.v` | 55 | ❌ almost no logic |
| `gpio_control_block.v` | 278 | ❌ too big for a first full run |
| **`clock_div.v`** | **214** | ✅ **chosen** |

**Why `clock_div`:** it is small, has a real hierarchy (`clock_div` → `even`, `odd`), is easy to verify (count the edges of `out`), and has flip-flops plus a generated clock, which makes it a good block for CTS and timing.

**📸 SS 1.1 — line counts and module / port list**

<img width="958" height="478" alt="image" src="https://github.com/user-attachments/assets/690e34cd-5648-4ce9-9cf5-e482191db8a9" />


## 4 · 🔌 Top module and ports

| Port | Direction | Width | Meaning |
|---|---|---|---|
| `in` | input | 1 | input clock (100 MHz in my run) |
| `N` | input | `SIZE` = 3 | divide value |
| `resetb` | input | 1 | asynchronous reset, active low |
| `out` | output | 1 | divided clock |

Parameter: `SIZE = 3` (number of bits of `N`).

## 5 · 🧱 Hierarchy and block diagram

```mermaid
flowchart TD
    T["clock_div (top)"] --> S["syncNp to syncN : synchronizer for N"]
    T --> E["even_0 : module even"]
    T --> O["odd_0 : module odd"]
    T --> M["output mux and enables"]
```

```bash
grep -nE "^module|even_0|odd_0" clock_div.v
```

**📸 SS 1.2 — module and instance lines (hierarchy)**

<img width="950" height="161" alt="image" src="https://github.com/user-attachments/assets/4ed79d16-16f7-474f-ad0b-2c2cfad3036a" />

**📸 SS 1.3 — hand-drawn block diagram**

<img width="1862" height="1067" alt="image" src="https://github.com/user-attachments/assets/3049e1a2-da58-449d-86e4-8489e2ed410c" />


## 6 · ⚙️ How the RTL works

| Piece | What it does (my own words) |
|---|---|
| **Synchronizer** | `N` goes through two flip-flops (`syncNp` → `syncN`), so a changing `N` does not cause metastability. On reset both load `CLK_DIV` (`3'b010` = divide by 2) |
| **`not_zero`** | is 1 when the upper bits of `N` are non-zero |
| **Even path** (`even_0`) | used when `syncN[0] = 0`, a counter makes the slower clock |
| **Odd path** (`odd_0`) | used when `syncN[0] = 1`, counters on both clock edges plus an XOR give a **50% duty cycle** |
| **Output mux** | `out = (out_odd & syncN[0] & not_zero) \| (out_even & !syncN[0])` |

So the lowest bit of `N` selects the odd or the even divider.

## 7 · 📦 Dependent RTL files

| File | Why it is needed |
|---|---|
| [`clock_div.v`](evidence/clock_div.v) | the block (modules `clock_div`, `odd`, `even`) |
| [`defines.v`](evidence/defines.v) | line 59: `` `define CLK_DIV 3'b010 ``. Used by `clock_div.v` on lines 47, 48, 89, 108 and 115 |

`clock_div` itself is used by `caravel_clocking.v`, `caravel_netlists.v` and `caravan_netlists.v`.

> ⚠️ If `defines.v` is missing, synthesis stops with `undefined macro CLK_DIV`. See [Phase 7](../Phase7-debugging/README.md).

**📸 SS 1.4 — `CLK_DIV` search and the dependent files**

<img width="1090" height="612" alt="image" src="https://github.com/user-attachments/assets/2599e23e-3099-49ff-8d37-6d351f45f5e2" />

<img width="1090" height="108" alt="image" src="https://github.com/user-attachments/assets/bddefc7f-9fc2-4816-9745-ffd213343288" />

<img width="1090" height="127" alt="image" src="https://github.com/user-attachments/assets/be8adc3b-9334-4663-9a59-fb0d627fe8d5" />

## 8 · 💻 Commands used

| Command | What it does |
|---|---|
| `wc -l <files>` | counts lines of each file, my quick size check |
| `grep -nE "^\s*module\|^\s*(input\|output\|inout)" f.v` | lists module names and ports with line numbers |
| `grep -nE "parameter\|always\|assign\|negedge\|posedge" f.v` | shows how the logic is built |
| `grep -rn "CLK_DIV" <dir>` | finds where a macro is used or defined |
| `grep -rln "clock_div" <dir>` | lists files that use the block |
| `sed -n '44,50p' f.v` | prints only lines 44 to 50 |

## 9 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `clock_div.v`, `defines.v`

**✅ Checklist**
- [x] One block chosen, with the reason
- [x] Top module, ports, hierarchy and dependencies identified
- [x] Hand-drawn block diagram
- [x] RTL hierarchy explanation
- [x] List of dependent RTL files

---
**💡 What I learned:** I first wanted `timer`, but it is not a separate RTL file. `clock_div` looked simple, but it needs `defines.v`, and that gave me my first error later.

---
**📝 Summary:** I chose `clock_div` because it is small, has `even` and `odd` sub-modules and is easy to check by counting output edges. The top module has `in`, `N`, `resetb` and `out`, and it depends on `defines.v`.
