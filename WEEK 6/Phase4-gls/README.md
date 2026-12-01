<div align="center">

# 🧪 Week 6 · Phase 4 — Gate-Level Simulation (GLS)

### Does the final netlist of `clock_div` work like the RTL?

![Phase](https://img.shields.io/badge/phase-4%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![GLS](https://img.shields.io/badge/GLS-3%2F3%20PASS-brightgreen?style=for-the-badge) ![Errors](https://img.shields.io/badge/compile%20errors-0-brightgreen?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 1 Dec 2026 · **Block:** `clock_div`
· [← Phase 3](../Phase3-implementation-outputs/README.md) · [Week 6 home](../README.md) · [Phase 5 →](../Phase5-waveforms/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [Testbench](#3--testbench) |
| 4 | [Integrating the netlist](#4--integrating-the-netlist) |
| 5 | [Makefile / simulation set-up](#5--makefile--simulation-set-up) |
| 6 | [GLS execution](#6--gls-execution) |
| 7 | [Commands used](#7--commands-used) |
| 8 | [Evidence and summary](#8--evidence-and-summary) |

---

## 1 · 🎯 Objective

Plug the generated gate-level netlist into a simulation flow, set it up, run GLS, and check that it runs without errors and gives the expected behaviour.

## 2 · 📊 Results at a glance

| N | Expected edges of `out` (200 input clocks) | GLS edges | Result |
|---|---|---|---|
| 2 | 100 | 100 | ✅ PASS |
| 3 | 66 (±1) | 67 | ✅ PASS |
| 4 | 50 | 50 | ✅ PASS |

The compile log was empty, so there were **no errors**.

```mermaid
flowchart LR
    A["6_final.v"] --> D["iverilog"]
    B["sky130 cell models"] --> D
    C["tb.v"] --> D
    D --> E["vvp"]
    E --> F["Monitor PASS lines and clock_div.vcd"]
```

## 3 · 🧪 Testbench

[`evidence/tb.v`](evidence/tb.v) is **one testbench used for both RTL and GLS**, so the only difference is the design under test.

| Step | What happens |
|---|---|
| `in` | toggles every 5 ns (100 MHz) |
| Reset | `resetb` starts high, goes low for 5 clocks (a real falling edge), then is released |
| Settle | 40 clocks wait, so the synchronizer takes the new `N` |
| Count | rising edges of `out` are counted over 200 input clocks |
| Check | expected = 200 / N, pass if the difference is 1 or less |
| Runs | N = 2, 3, 4, each prints a `Monitor:` line |
| Waveform | `$dumpfile("clock_div.vcd")` |

The result is the **`Monitor:` line**, not the `make` exit code.

## 4 · 🔌 Integrating the netlist

| | RTL run | GLS run |
|---|---|---|
| Design file | `clock_div.v` | `6_final.v` |
| Macro | `-DCLK_DIV=3'b010` | not needed (inside the netlist) |
| Cell models | none | `primitives.v`, `sky130_fd_sc_hd.v` from the PDK |
| Flags | `-g2012` | `-g2012 -DFUNCTIONAL "-DUNIT_DELAY=#1"` |

| Flag | Meaning |
|---|---|
| `-g2012` | use SystemVerilog-2012 rules |
| `-D...` | defines a macro from outside |
| `-DFUNCTIONAL` | sky130 models use the simple functional version (no timing checks) |
| `-DUNIT_DELAY=#1` | every gate gets a 1 ns delay |
| `-o x.vvp` | name of the compiled file |

## 5 · 🛠️ Makefile / simulation set-up

[`evidence/Makefile`](evidence/Makefile) holds the whole set-up, with the paths to the RTL (Phase 1), the netlist (Phase 3) and the PDK models.

```make
.RECIPEPREFIX = >
PDKV    = $(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/verilog
RTL     = ../../Phase1-block-selection/evidence/clock_div.v
NETLIST = ../../Phase3-implementation-outputs/evidence/netlists/6_final.v

rtl:
> iverilog -g2012 "-DCLK_DIV=3'b010" -o rtl.vvp tb.v $(RTL)
> vvp rtl.vvp | tee rtl_run.log | grep Monitor

gls:
> iverilog -g2012 -DFUNCTIONAL "-DUNIT_DELAY=#1" -o gl.vvp tb.v $(NETLIST) $(PDKV)/primitives.v $(PDKV)/sky130_fd_sc_hd.v
> vvp gl.vvp | tee gl_run.log | grep Monitor
```

`.RECIPEPREFIX = >` lets me use `>` instead of a TAB in the recipe lines.

**📸 SS 4.1 — Makefile and the netlist / model paths**

<img width="1019" height="317" alt="image" src="https://github.com/user-attachments/assets/2a9103db-4f3e-4987-8508-87a27cd0b60f" />

<img width="1283" height="56" alt="image" src="https://github.com/user-attachments/assets/a11d4d9c-4406-48ad-bc3c-f36b88aa9569" />


## 6 · ▶️ GLS execution

```bash
cd "WEEK 6/Phase4-gls/evidence"
make gls
```

**📸 SS 4.2 — `make gls` with the 3 PASS lines**

<img width="1090" height="164" alt="image" src="https://github.com/user-attachments/assets/d2d5f254-14aa-473a-9f79-ca0fe3eaf333" />


## 7 · 💻 Commands used

| Command | What it does |
|---|---|
| `iverilog -g2012 -D... -o x.vvp files` | compiles the design, testbench and cell models |
| `vvp x.vvp` | runs the compiled simulation |
| `grep Monitor log` | shows only the testbench verdict lines |
| `tee file` | shows the output on screen and saves it |
| `make gls` / `make rtl` | runs the targets in the Makefile |
| `V=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/verilog` | stores the cell model folder in a variable |

## 8 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `tb.v`, `Makefile`, `gl_run.log`, `rtl_run.log`

**✅ Checklist**
- [x] Gate-level netlist integrated
- [x] Makefile / simulation set-up written
- [x] GLS runs with no errors
- [x] GLS matches the expected behaviour

---
**💡 What I learned:** GLS needs the netlist plus a simulation model for every cell, and the testbench verdict, not the exit code, is the real result.

---
**📝 Summary:** I simulated `6_final.v` with the sky130 cell models using one shared testbench. GLS compiled cleanly and passed for N = 2, 3 and 4.
