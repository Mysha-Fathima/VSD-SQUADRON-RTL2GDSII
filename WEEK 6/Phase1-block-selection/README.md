<div align="center">

# 🔍 Phase 1 — Block Selection and RTL Analysis

![Block](https://img.shields.io/badge/block-clock__div-blue?style=for-the-badge)
![Lines](https://img.shields.io/badge/RTL-214%20lines-informational?style=for-the-badge)

</div>

[⬅ Back to Week 6](../README.md) · [Next: Phase 2 ➡](../Phase2-rtl2gds-implementation/README.md)

## 1 · Candidates I checked

I listed `caravel/verilog/rtl` and counted lines.

| Candidate | Lines | Decision |
|---|---|---|
| `timer` | – | ❌ no separate RTL file (inside the generated LiteX core, only `timer_tb.v` testbenches) |
| `debug_regs.v` | 44 | ❌ one flat Wishbone module, little hierarchy |
| `user_id_programming.v` | 57 | ❌ almost no logic |
| `xres_buf.v` | 55 | ❌ almost no logic |
| `gpio_control_block.v` | 278 | ❌ too big for a first full run |
| **`clock_div.v`** | **214** | ✅ **chosen** |

**Why `clock_div`:** small (most lines are comments), real hierarchy, easy to verify (count the edges of `out`), and it has flip-flops and a generated clock, which makes it useful for CTS and timing.

```bash
wc -l clock_div.v debug_regs.v gpio_control_block.v user_id_programming.v xres_buf.v
grep -nE "^\s*module|^\s*(input|output|inout)" clock_div.v debug_regs.v
```

**📸 SS 1.1 — line counts and module and port list**

<img width="1090" height="585" alt="image" src="https://github.com/user-attachments/assets/49a2b97d-33f7-4602-bcfd-60ace36880cd" />


## 2 · Top module and ports

| Port | Direction | Width | Meaning |
|---|---|---|---|
| `in` | input | 1 | input clock (100 MHz in my run) |
| `N` | input | `SIZE` = 3 | divide value |
| `resetb` | input | 1 | asynchronous reset, active low |
| `out` | output | 1 | divided clock |

## 3 · Hierarchy and block diagram

```mermaid
flowchart TD
    T["clock_div (top)"] --> E["even_0 : module even"]
    T --> O["odd_0 : module odd"]
    T --> S["syncN, syncNp : synchronizer for N"]
    T --> M["output mux and enable logic"]
```

```bash
grep -nE "^module|even_0|odd_0" clock_div.v
```

**📸 SS 6.4 — module and instance lines**

<img width="900" src="PASTE_LINK_SS6_4" />

**📸 SS 6.1 — hand-drawn block diagram**

<img width="900" src="PASTE_LINK_SS6_1" />

## 4 · How it works (my own words)

| Piece | What it does |
|---|---|
| **Synchronizer** | copies `N` through two flip-flops (`syncNp` → `syncN`) so a changing `N` does not cause metastability. On reset both load the macro `CLK_DIV` (default `3'b010` = divide by 2) |
| **`not_zero`** | is 1 when the upper bits of `N` are non-zero |
| **Even path** (`even_0`) | used when `syncN[0] = 0`. A counter makes the slower clock |
| **Odd path** (`odd_0`) | used when `syncN[0] = 1`. It uses counters on both clock edges and an XOR, to **guarantee a 50% duty cycle** |
| **Output mux** | `out = (out_odd & syncN[0] & not_zero) \| (out_even & !syncN[0])` |

So the lowest bit of `N` chooses the odd or even divider.

## 5 · Dependent RTL files

| File | Why needed |
|---|---|
| `clock_div.v` | the block (modules `clock_div`, `odd`, `even`) |
| `defines.v` | line 59: `` `define CLK_DIV 3'b010 ``. Used by `clock_div.v` on lines 47, 48, 89, 108, 115 |

Used by: `caravel_clocking.v`, `caravel_netlists.v`, `caravan_netlists.v`.

```bash
grep -rn "CLK_DIV" ~/work/vsdsquadron-soc/caravel/verilog/rtl | head -5
grep -rln "clock_div" ~/work/vsdsquadron-soc/caravel/verilog/rtl
```

**📸 SS 6.5 — `CLK_DIV` search and the `defines.v` line**

<img width="900" src="PASTE_LINK_SS6_5" />

## 6 · Evidence

| File | Location |
|---|---|
| `clock_div.v`, `defines.v` | [`evidence/`](evidence/) |
