<div align="center">

# 📘 Week 5 · Phase 2 — Modify the Verification Flow for GLS

### Extend the Week 3 flow so it simulates the gate-level wrapper

![Phase](https://img.shields.io/badge/phase-2%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![First GLS](https://img.shields.io/badge/first%20GLS%20test-PASS-brightgreen?style=for-the-badge) ![Mode](https://img.shields.io/badge/mode-hybrid%20GLS-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 1](../Phase1-netlist-integration/README.md) · [Week 5 home](../README.md) · [Phase 3 →](../Phase3-standalone-gls/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Environment](#2--environment) |
| 3 | [Why hybrid GLS](#3--why-hybrid-gls) |
| 4 | [Changes made](#4--changes-made) |
| 5 | [Snippets](#5--snippets) |
| 6 | [Screenshots](#6--screenshots) |
| 7 | [Explanation in simple words](#7--explanation-in-simple-words) |
| 8 | [Commands used](#8--commands-used) |
| 9 | [Evidence and summary](#9--evidence-and-summary) |

---

## 1 · 🎯 Objective

Use the existing Week 3 Makefiles (no new flow) so that `SIM=GL` simulates my gate-level `user_project_wrapper`, with **no missing module or library errors**.

## 2 · 🖥️ Environment

| Item | Value |
|---|---|
| Platform | Windows laptop, WSL2 Ubuntu 24.04 (Codespaces quota was used up) |
| Simulator | `iverilog` and `vvp`, waveforms in GTKWave |
| Compiler | `riscv64-unknown-elf-gcc` 13.2.0 |
| PDK | sky130A with `ciel`, version `2fdf40d5736413bb321c31418462aefc17b919b8`, in `~/pdk` |

## 3 · 🧠 Why hybrid GLS

The gate-level files of the other Caravel blocks (housekeeping, GPIO blocks, PLL, management core) are **not in my clone**. The task asks to replace `__user_project_wrapper`, so I replaced exactly that block and kept the rest as RTL. Testbench, firmware and expected values stay the same as in Week 3, so the comparison is fair.

```mermaid
flowchart LR
    A["Week 3 flow: RTL wrapper"] -->|replace only this block| B["6_final.v saved as gl/__user_project_wrapper.v"]
    C["Rest of Caravel: RTL"] --> D["iverilog with GL flags"]
    B --> D
    E["sky130 cell models from PDK"] --> D
    D --> F["vvp run, PASS or FAIL, vcd waveform"]
```

## 4 · 🛠️ Changes made

| # | Change | Why | Where |
|---|---|---|---|
| 1 | Paths from a settings file, not edited in each Makefile | Makefiles use `?=` (use my value only if not set) | [`gls_env.sh`](evidence/gls_env.sh) |
| 2 | `-march=rv32i` → `-march=rv32i_zicsr` in 20 Makefiles | GCC 13 needs the CSR extension named | `sed -i.bak` |
| 3 | `caravel/verilog/gl/` created with shortcuts to the RTL files | the GL include list looks in `gl/` | `ln -sf` |
| 4 | My netlist copied to `gl/__user_project_wrapper.v` | the actual RTL → gate-level swap | `cp` |
| 5 | 8 power ports added to that copy (`vdda1 vdda2 vssa1 vssa2 vccd1 vccd2 vssd1 vssd2`) | the ORFS netlist has no power pins, Caravel connects them with `-DUSE_POWER_PINS` | `sed`, original kept as `.orig` |
| 6 | SRAM model linked into `cvc-pdk/` | include list expects it there, the PDK has it | `ln -sf` |
| 7 | New `includes.gl.caravel` = RTL list + PDK cell lines | original list wanted gate-level files I do not have | [new](evidence/includes.gl.caravel), [original](evidence/includes.gl.caravel.orig_gl) |
| 8 | Duplicate lines removed (82 → 64) comparing **full paths** | "module already declared" errors | `awk` |
| 9 | `gpio_defaults_block_0403/0801/1803.v` commented out | numbered variants are not in the clone, generic block already loaded | `sed` |
| 10 | Standalone: linked `gl/mgmt_core.v`, commented `DFFRAM.v`, added `RAM128.v` and `RAM256.v` | missing-module errors, see [Phase 3](../Phase3-standalone-gls/README.md) | `ln`, `sed`, `printf` |
| 11 | Four testbenches: `integer i;` moved above the first `task` | newer `iverilog` rule | diffs in [Phase 4](../Phase4-caravel-gls/evidence/) |

## 5 · 💻 Snippets

**Settings file (`gls_env.sh`)**
```bash
export DESIGNS=$HOME/work/vsdsquadron-soc
export PDK_ROOT=$HOME/pdk
export GCC_PATH=$(dirname $(which riscv64-unknown-elf-gcc))
```

**Compiler flag fix in all test Makefiles**
```bash
sed -i.bak 's/-march=rv32i\b/-march=rv32i_zicsr/' tests-caravel/*/Makefile tests-standalone/*/Makefile
```

**The GL command the Makefile runs (from my log)**
```
iverilog -Ttyp -DFUNCTIONAL -DGL -DSIM -DUSE_POWER_PINS -DUNIT_DELAY=#1 \
  -f .../includes/includes.gl.caravel \
  -o gpio_mgmt.vvp .../caravel/verilog/gl/__user_project_wrapper.v gpio_mgmt_tb.v
```

**Power ports added to the wrapper copy**
```verilog
module user_project_wrapper (vdda1, vdda2, vssa1, vssa2, vccd1, vccd2, vssd1, vssd2,
  ... original ports ...);
  ...
  inout vdda1, vdda2, vssa1, vssa2, vccd1, vccd2, vssd1, vssd2;
endmodule
```

**Duplicate removal by full path**
```bash
awk '/^ *#/ {print; next} !s[$NF]++' includes.gl.caravel.before_dedup > includes.gl.caravel
```

## 6 · 📸 Screenshots

**SS 2.1 — PDK installed (`ls` of `~/pdk/sky130A/libs.ref` and the model folders)**

<img width="1090" height="835" alt="image" src="https://github.com/user-attachments/assets/502ee204-919c-4446-a1a6-37870d83e9b5" />


**SS 2.2 — `zicsr` error before, corrected `march` lines after**

<img width="1090" height="381" alt="image" src="https://github.com/user-attachments/assets/8e8a9846-9191-4a6e-8fdd-e20705fe7ff1" />

<img width="1090" height="450" alt="image" src="https://github.com/user-attachments/assets/e77522ac-8250-470f-9070-ecffd701f3da" />

**SS 2.3 — the `iverilog` GL command with `-DGL` and `gl/__user_project_wrapper.v`**

<img width="1090" height="585" alt="image" src="https://github.com/user-attachments/assets/98991648-1c1c-490c-9ffc-cde02e40c5c8" />


**SS 2.4 — wrapper copy with the power ports (`grep -n vccd1`)**

<img width="1090" height="147" alt="image" src="https://github.com/user-attachments/assets/1cf08331-3673-4e17-a7cb-4db9bd78eec7" />


**SS 2.5 — first GLS test passing: `Monitor: Test Mgmt GPIO (GL) Passed`**

<img width="1090" height="146" alt="image" src="https://github.com/user-attachments/assets/65c4ea4e-b66d-497e-a5e8-6531596ec8bf" />


## 7 · 🧩 Explanation in simple words

The test folders already knew how to run a gate-level simulation. They just assumed a different machine (the course VM) and a full set of gate-level files that I do not have. So I did not write a new flow. I pointed the old one to my paths, fixed what the newer compiler complained about, and gave the simulator a corrected parts list. The only real difference from RTL is one file: the wrapper.

## 8 · 💻 Commands used

| Command | What it does |
|---|---|
| `source ~/work/gls_env.sh` | loads my paths into the terminal |
| `ciel enable --pdk-family sky130 --pdk-root ~/pdk <version>` | installs the sky130 PDK |
| `sed -i.bak 's/a/b/' file` | edits a file in place and keeps a backup |
| `ln -sf <target> <link>` | creates a shortcut instead of copying |
| `cp <a> <b>` | copies a file (backups, the netlist) |
| `grep -n "text" file` | finds lines with line numbers |
| `awk '!s[$NF]++'` | keeps the first occurrence of every path |
| `wc -l` | counts lines (82 → 64) |
| `make SIM=GL GCC_PREFIX=riscv64-unknown-elf` | runs the gate-level test |
| `tee file` | shows output and saves it |

## 9 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `gls_env.sh`, `gls_gpio_mgmt_caravel.txt`, `includes.gl.caravel`, `includes.gl.caravel.orig_gl`, `includes.gl.caravel.before_dedup`, `includes.gl.standalone`, `includes.gl.standalone.bak_ram`

**✅ Checklist**
- [x] Existing Makefile flow extended, no new flow
- [x] Gate-level wrapper used instead of RTL
- [x] All dependent files included
- [x] No missing module or library errors in the Caravel runs
- [x] Changes explained

**💡 What I learned:** a Makefile with `?=` can be controlled from outside, so I did not edit 19 files for paths. Also, "No such file" needs a file added, while "already declared" needs a file removed.

**📝 Summary:** I kept the Week 3 flow and changed only what was needed: paths, the `zicsr` flag, the parts list and the wrapper file. The simulator now builds a design with a gate-level wrapper, and the first test (`gpio_mgmt`) passes.
