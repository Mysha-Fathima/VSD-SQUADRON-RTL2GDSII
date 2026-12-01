<div align="center">

# 📘 Week 5 · Phase 7 — Debugging

### Every problem I hit while moving from RTL to gate-level simulation

![Phase](https://img.shields.io/badge/phase-7%20of%207-blue?style=for-the-badge) ![Solved](https://img.shields.io/badge/issues%20solved-11-brightgreen?style=for-the-badge) ![Open](https://img.shields.io/badge/open-6%20standalone%20not%20completed-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 6](../Phase6-rtl-vs-gls/README.md) · [Week 5 home](../README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [My debugging method](#2--my-debugging-method) |
| 3 | [Issues at a glance](#3--issues-at-a-glance) |
| 4 | [The main issues in detail](#4--the-main-issues-in-detail) |
| 5 | [Problems with my own scripts](#5--problems-with-my-own-scripts) |
| 6 | [Checklist from the task](#6--checklist-from-the-task) |
| 7 | [Commands used](#7--commands-used) |
| 8 | [Final status and summary](#8--final-status-and-summary) |

---

## 1 · 🎯 Objective

Document the problems, the steps I took and the final status. In this week the verdicts matched RTL, so there was **no functional mismatch to debug**. All the debugging was about making the flow compile and run, and about runtime.

## 2 · 🧭 My debugging method

```mermaid
flowchart TD
    A["Run make SIM=GL"] --> B["Read only the FIRST error"]
    B --> C{"What kind?"}
    C -->|No such file| D["Add or link the file"]
    C -->|Unknown module| E["Add the file to the include list"]
    C -->|Already declared| F["Remove the duplicate"]
    C -->|Compiler or syntax| G["Fix the flag or the source"]
    D --> H["Back up before every edit"]
    E --> H
    F --> H
    G --> H
    H --> A
```

## 3 · 📊 Issues at a glance

| # | Problem | Where | Fix | Status |
|---|---|---|---|---|
| 1 | `unrecognized opcode csrw ... zicsr required` | firmware compile | `-march=rv32i_zicsr` in 20 Makefiles | ✅ |
| 2 | `cvc-pdk/sky130_sram_...v: No such file` | `iverilog` | symlink to the PDK SRAM model | ✅ |
| 3 | `Unknown module type` for 6 blocks (`clock_div`, `digital_pll`, `gpio_control_block`, `housekeeping_spi`, `mgmt_core_wrapper`, `mgmt_protect`) | `iverilog` | GL include list = RTL list + PDK cells (hybrid GLS) | ✅ |
| 4 | `gpio_defaults_block_0403.v: No such file` | `iverilog` | numbered lines commented, generic block already loaded | ✅ |
| 5 | `Module ... was already declared` (68 errors) | `iverilog` | removed duplicate include lines | ✅ |
| 6 | `Unknown module type ..._udp_pwrgood_pp$P` | `iverilog` | my first dedup compared names only and dropped the second `primitives.v`, redone with full paths | ✅ |
| 7 | `port vccd1 is not a port of mprj` (16 errors) | `iverilog` | 8 power ports added to the wrapper copy | ✅ |
| 8 | `Could not find variable i` in 4 testbenches | `iverilog` | `integer i;` moved above the first task | ✅ |
| 9 | Standalone: `gl/mgmt_core.v`, `gl/DFFRAM.v` missing | `iverilog` | symlink, leftover line commented | ✅ |
| 10 | Standalone: `Unknown module type RAM128 / RAM256` | `iverilog` | appended both to the include list | ✅ |
| 11 | RTL re-run failed: numbered `gpio_defaults` files and `debug_regs` | `iverilog` | commented the numbered lines, added `debug_regs.v` | ✅ |
| 12 | Standalone GLS does not finish in 40 minutes | runtime | see section 4.5 | ⚠️ documented |

## 4 · 🧪 The main issues in detail

### 4.1 `zicsr` (toolchain version)
**Symptom:** firmware did not compile: `unrecognized opcode csrw mtvec,t0, extension zicsr required`.
**Cause:** the Makefile was written for GCC 8. In GCC 13 the CSR instructions are a separate extension.
**Fix:** `-march=rv32i_zicsr`.

**📸 SS 7.1 — error and corrected `march` line**

<img width="1090" height="381" alt="image" src="https://github.com/user-attachments/assets/58aaeb8f-2f0a-4bba-a513-6881d39dbeca" />


### 4.2 Missing gate-level files (the big one)
**Symptom:** one error after another: missing SRAM file, 6 unknown modules, missing numbered GPIO files, then duplicates.
**Cause:** the GL include list expects gate-level versions of the whole chip, which are not in my clone. The task only needs the wrapper to be gate-level.
**Steps:** (a) saved the original list, (b) built a new list from the RTL list plus PDK cell files, (c) commented the numbered files, (d) removed duplicates comparing the **full path**.
**Lesson:** my first dedup compared only file names, and two different libraries both have a `primitives.v`. A duplicate check must use the full path.

**📸 SS 7.2 — `Unknown module type` errors (6 modules)**

<img width="1090" height="368" alt="image" src="https://github.com/user-attachments/assets/cac88763-40b3-4e0c-9938-c726947598a3" />


**📸 SS 7.3 — `already declared` errors, and line count before and after dedup (82 → 64)**

<img width="1090" height="271" alt="image" src="https://github.com/user-attachments/assets/2fadb4ab-00e9-40ab-8089-ca21457c3649" />


**📸 SS 7.4 — `udp_pwrgood` errors from the name-only dedup**

<img width="1090" height="608" alt="image" src="https://github.com/user-attachments/assets/56dd959f-8e97-476c-b8dc-140587f9d443" />

### 4.3 Netlist without power pins
**Symptom:** `port vccd1 is not a port of mprj` (8 ports, shown twice).
**Cause:** Caravel connects power pins when `-DUSE_POWER_PINS` is set, but the ORFS netlist is written without them.
**Fix:** added the 8 power ports to the copy in `gl/` (original kept as `.orig`): [`power_ports_fix.diff`](evidence/power_ports_fix.diff).

**📸 SS 7.5 — the power port error**


<img width="1090" height="146" alt="image" src="https://github.com/user-attachments/assets/0d99ea4e-c309-4d75-beab-7007600a3d1e" />

### 4.4 Testbench variable declared too late
**Symptom:** `Could not find variable i in hkspi_tb.read_byte` in 4 tests.
**Cause:** newer `iverilog` needs a variable declared before use.
**Fix:** moved `integer i;` above the first `task`. Diffs: [Phase 4 evidence](../Phase4-caravel-gls/evidence/).

**📸 SS 7.6 — the `Could not find variable i` errors**

<img width="1090" height="560" alt="image" src="https://github.com/user-attachments/assets/037b16e5-4773-4a9f-a5d3-5a27db5f611f" />


### 4.5 Standalone files and runtime
**Symptom:** `gl/mgmt_core.v` and `gl/DFFRAM.v` missing, then `Unknown module type RAM128`. After that the compile worked, but the simulation ran so long that my 20-minute limit stopped it (`Terminated`).
**Cause:** the gate-level management core wrapper has about 176,000 lines and `iverilog` uses one core.
**Steps:** linked or commented the missing files, appended `RAM128.v` and `RAM256.v`, then ran all 7 tests in the background with a longer limit.

**📸 SS 7.7 — `Unknown module type: RAM128` and the `Terminated` screen**

<img width="1555" height="540" alt="image" src="https://github.com/user-attachments/assets/1d539a58-5fd5-4ae9-a2e5-ed17fc1b86a4" />


**Final result:**
- *"`mem`, `uart` and `spi_master` did not finish inside 40 minutes, and `timer`, `irq`, `debug` did not finish inside 15 minutes, in standalone GLS. `mem`, `uart` and `spi_master` pass in Caravel GLS, and `timer`, `irq`, `debug` time out in RTL too, so I treat this as a runtime limit of my laptop, not as a mismatch."*


## 5 · 🔧 Problems with my own scripts

My first result-reading script missed lowercase `passed` and other wording (`UART Test (GL) passed`), so some passing tests showed `NO RESULT`. I read the logs and widened the search pattern. A commented-out line (`#-v ...caravel_core.v`) also fooled one of my checks: when checking if a file is loaded, only **uncommented** lines count.

## 6 · 🧭 Checklist from the task

| Check | Result |
|---|---|
| Netlist completeness | all 36 cells have models, wrapper ports complete after adding power pins |
| Missing libraries | PDK installed, SRAM model linked, missing `gl/` files resolved |
| Incorrect Makefile integration | include lists corrected, `zicsr` flag fixed |
| Timing-related issues | not applicable, functional GLS without SDF |

## 7 · 💻 Commands used

| Command | What it does |
|---|---|
| `grep -iE "error\|No such\|Unknown module" <log> \| sort -u \| head` | shows the distinct errors only |
| `cp file file.bak` / `sed -i.bak` | backup before every edit |
| `ln -sf <target> <link>` | shortcut for a missing file |
| `sed -i '/pattern/ s/^/#/' file` | comments out a line |
| `awk '!s[$NF]++'` | removes duplicate include lines by full path |
| `diff -u old new > file.diff` | saves the exact change |
| `find ~/work -name "x.v"` | looks for a missing file anywhere |
| `timeout`, `nohup ... &` | time limit and background run |

## 8 · 📌 Final status and summary

- **Caravel:** no mismatch, 12 of 12 match Week 3.
- **Standalone:** only `gpio_mgmt` finished (PASS). The other six hit the time limit and are recorded as not completed.
- **`pll` and `sysctrl`:** fail in RTL and in GLS. The cause is not confirmed. My guess is the newer toolchain (GCC 13 and a newer `iverilog`), which can be tested with the course's original compiler.

**✅ Checklist**
- [x] Issues described
- [x] Debugging steps documented
- [x] Resolution or status written for each
- [x] Standalone status filled

**🗃️ Evidence:** [`evidence/`](evidence/): `power_ports_fix.diff`, error logs, include list backups

**💡 What I learned**
- Read the first error only, find its kind, fix it, and run again.
- "No such file" needs a file added, "already declared" needs a file removed.
- A backup before each edit makes changes easy to show and undo.

**📝 Summary:** no functional mismatch was found. The work was making the gate-level flow compile: a compiler flag, missing and duplicate files in the include lists, missing power pins in the netlist and a testbench declaration order. Standalone gate-level runs are slow because of the very large management core.
## 🔄 Update — 1 Dec 2026

The standalone GLS of `mem`, `uart` and `spi_master` was re-run in the background with an 8-hour limit. All three finished and **PASS** (the testbench printed its `Monitor: ... passed` line). So standalone GLS is now **4 PASS** (`gpio_mgmt`, `mem`, `uart`, `spi_master`). `timer`, `irq` and `debug` were not re-run, because they time out in RTL too, so a timeout there is the expected result. Wherever this README says "not completed" for the first three tests, this update replaces it. Logs: `Phase3-standalone-gls/evidence/tests-standalone_<test>_long.txt`.
