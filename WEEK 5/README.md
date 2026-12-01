<div align="center">

# 📘 Week 5 — Gate-Level Simulation (GLS)

### Does my synthesized `user_project_wrapper` behave like the RTL? Complete record

![Phases](https://img.shields.io/badge/phases-7-blue?style=for-the-badge)
![Caravel](https://img.shields.io/badge/Caravel%20GLS-10%20PASS%20·%202%20FAIL-brightgreen?style=for-the-badge)
![Match](https://img.shields.io/badge/match%20with%20RTL-12%2F12%20Caravel-brightgreen?style=for-the-badge)
![Standalone](https://img.shields.io/badge/Standalone-4%20PASS%20·%203%20expected%20timeouts-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
**Design:** `user_project_wrapper` (final ORFS netlist from Week 4)
**Repository:** [VSDSquadron SoC](https://github.com/vsdip/vsdsquadron-soc) · branch `add-vsdsquadron-soc-folders`

</div>

---

## 🗂️ Navigation

| Phase | What it covers | Link |
|---|---|---|
| 1 | Choose and check the gate-level netlist | [Phase 1](Phase1-netlist-integration/README.md) |
| 2 | Modify the verification flow for GLS | [Phase 2](Phase2-makefile-modification/README.md) |
| 3 | GLS of the 7 standalone tests | [Phase 3](Phase3-standalone-gls/README.md) |
| 4 | GLS of the 12 Caravel tests | [Phase 4](Phase4-caravel-gls/README.md) |
| 5 | GTKWave visualization | [Phase 5](Phase5-gtkwave/README.md) |
| 6 | RTL vs GLS comparison | [Phase 6](Phase6-rtl-vs-gls/README.md) |
| 7 | Debugging | [Phase 7](Phase7-debugging/README.md) |
| Extra | Short summaries | [makefile_changes.md](makefile_changes.md) · [standalone_gls_results.md](standalone_gls_results.md) · [caravel_gls_results.md](caravel_gls_results.md) |

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Environment](#2--environment) |
| 3 | [Results at a glance](#3--results-at-a-glance) |
| 4 | [Netlist used](#4--netlist-used) |
| 5 | [Makefile modifications](#5--makefile-modifications) |
| 6 | [GLS execution steps](#6--gls-execution-steps) |
| 7 | [GTKWave analysis](#7--gtkwave-analysis) |
| 8 | [RTL vs GLS comparison](#8--rtl-vs-gls-comparison) |
| 9 | [Debugging notes](#9--debugging-notes) |
| 10 | [Commands used](#10--commands-used) |
| 11 | [Open items, checklist, evidence](#11--open-items-checklist-and-evidence) |
| 12 | [What I learned](#12--what-i-learned) |

---

## 1 · 🎯 Objective

In **Week 3** I verified the SoC with RTL simulation. In **Week 4** I turned `user_project_wrapper` into a gate-level netlist. In **Week 5** I put that netlist back into the Week 3 tests and checked that the chip still behaves the same.

Why this matters: if a test passes in RTL but fails in GLS, something went wrong between the design and its implementation. If both give the same answer, the netlist is a faithful copy of the RTL.

```mermaid
flowchart LR
    A["Week 3: RTL wrapper and tests"] --> C["Same testbench and firmware"]
    B["Week 4: 6_final.v netlist"] --> D["Week 5: netlist replaces the RTL wrapper"]
    D --> C
    C --> E["iverilog with GL flags and sky130 cell models"]
    E --> F["PASS or FAIL and a .vcd waveform"]
    F --> G["Compare with Week 3 results"]
```

## 2 · 🖥️ Environment

| Item | Value |
|---|---|
| Platform | Windows laptop, WSL2 Ubuntu 24.04 (Codespaces quota was used up) |
| Simulator | Icarus Verilog (`iverilog` compiles, `vvp` runs) |
| Waveform viewer | GTKWave 4.0 |
| Firmware compiler | `riscv64-unknown-elf-gcc` 13.2.0, `-march=rv32i_zicsr` |
| PDK | sky130A, installed with `ciel`, version `2fdf40d5736413bb321c31418462aefc17b919b8`, in `~/pdk` |
| Mode | **hybrid GLS**: gate-level `user_project_wrapper`, RTL for the rest of Caravel |

## 3 · 📊 Results at a glance

```mermaid
pie showData
    title Caravel GLS results (12 tests)
    "PASS" : 10
    "FAIL (same as RTL)" : 2
```

| Suite | Total | GLS PASS | GLS FAIL | Not completed | Match with Week 3 |
|---|---|---|---|---|---|
| Caravel | 12 | 10 | 2 (`sysctrl` timeout, `pll`) | 0 | **12 / 12** |
| Standalone | 7 | 4 | 0 | 3 (timer, irq, debug) | 4 of 4 completed match |

### Standalone GLS result table

| Test | RTL Status (Week 3) | GLS Status |
|---|---|---|
| GPIO Mgmt | ✅ PASS | ✅ PASS |
| mem | ✅ PASS | ✅ PASS |
| uart | ✅ PASS | ✅ PASS |
| timer | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| irq | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| debug | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| spi_master | ✅ PASS | ✅ PASS |

### Caravel GLS result table

| Test | RTL Status (Week 3) | GLS Status |
|---|---|---|
| user_pass_thru | ✅ PASS | ✅ PASS |
| uart | ✅ PASS | ✅ PASS |
| sysctrl | ❌ FAIL (timeout) | ❌ FAIL (timeout) |
| sram_exec | ✅ PASS | ✅ PASS |
| spi_master | ✅ PASS | ✅ PASS |
| pullupdown | ✅ PASS | ✅ PASS |
| pll | ❌ FAIL | ❌ FAIL |
| pass_thru_fix | ✅ PASS | ✅ PASS |
| mem | ✅ PASS | ✅ PASS |
| hkspi_power | ✅ PASS | ✅ PASS |
| gpio_mgmt | ✅ PASS | ✅ PASS |
| hkspi | ✅ PASS | ✅ PASS |

**📸 SS W5.1 — Caravel summary table**

<img width="1090" height="172" alt="image" src="https://github.com/user-attachments/assets/0559a98b-3f3b-4d61-8029-f1dc57f02b7c" />


**📸 SS W5.2 — Standalone summary table**

<img width="1090" height="144" alt="image" src="https://github.com/user-attachments/assets/10f95dbc-5118-4f60-b80d-d3f53144895f" />


## 4 · 📦 Netlist used

`WEEK 4/Phase5-gate-level-outputs/evidence/netlists/6_final.v` — the final ORFS netlist (63 KB, top module `user_project_wrapper`, 36 different sky130 cells, all with models in the PDK).

**Why this one:** it is the last stage of the flow, so it is the closest to the real chip, and it has the same module name and ports as the RTL wrapper. Details: [Phase 1](Phase1-netlist-integration/README.md).

## 5 · 🛠️ Makefile modifications

I extended the Week 3 flow. I did not create a new one.

| # | Change | Why |
|---|---|---|
| 1 | Paths from a settings file (`DESIGNS`, `PDK_ROOT`, `GCC_PATH`) | The Makefiles use `?=`, so they accept my values without editing |
| 2 | `-march=rv32i` → `-march=rv32i_zicsr` in 20 Makefiles | GCC 13 needs the CSR extension named |
| 3 | `gl/__user_project_wrapper.v` = my netlist, plus 8 power ports | The actual RTL → gate-level swap |
| 4 | New GL include list (RTL list + PDK cells, no duplicates) | Gate-level files of the other blocks are not in my clone |
| 5 | Standalone: missing `gl/` files linked, `RAM128.v` and `RAM256.v` added | Missing-module errors |
| 6 | Four testbenches: `integer i;` moved above the first `task` | Newer `iverilog` needs declaration before use |

Full table, snippets and screenshots: [Phase 2](Phase2-makefile-modification/README.md).

## 6 · ▶️ GLS execution steps

<details>
<summary><b>Click to expand: how to reproduce</b></summary>

**1. Start the environment**
```bash
wsl -d Ubuntu-24.04
source ~/OpenROAD-flow-scripts/.venv/bin/activate
source ~/tools/oss-cad-suite/environment
source ~/work/gls_env.sh
```

**2. Run one test in GL mode**
```bash
cd $DESIGNS/caravel_mgmt_soc_litex/verilog/dv/tests-caravel/<test>      # or tests-standalone/<test>
make clean
make SIM=GL GCC_PREFIX=riscv64-unknown-elf
```

**3. Read the verdict from the log**
```bash
grep -iE "Monitor|passed|failed|timeout" <log>
```

**4. Open the waveform**
```bash
gtkwave GL-<test>.vcd &
```

**5. All tests in one go (background)**
```bash
nohup bash ~/work/run_standalone_gls.sh > /dev/null 2>&1 &
bash ~/work/run_all_gls.sh
```

</details>

## 7 · 🌊 GTKWave analysis

I opened the RTL and the GL waveform of `gpio_mgmt` (pass) and `pll` (fail), with the **same saved signal list** in both windows so the comparison is fair.

| Key signal | What it shows |
|---|---|
| `clock` | the design is running |
| `RSTB` | reset released at the start |
| `gpio` | pulses made by the firmware, this is the test activity |
| `checkbits` | in `pll`, steps `A040`, `A041`, `A042` |
| `spivalue`, `ucount` | SPI value and counter of the `pll` test |

For `pll` the GL file has **23,825 signals** and the RTL file **19,080**. The extra signals are the internal nets of the gate-level wrapper, which proves the netlist is really simulated. Details: [Phase 5](Phase5-gtkwave/README.md).

**📸 SS W5.3 — `gpio_mgmt` RTL and GL side by side**

<img width="1917" height="633" alt="image" src="https://github.com/user-attachments/assets/8168a730-e9d6-4076-b9a6-6ef27d93adcc" />


## 8 · ⚖️ RTL vs GLS comparison

All 12 Caravel results match, including the two failures. No functional mismatch was seen. Small differences (a bigger GL waveform file, the text `(RTL)` printed by one testbench even in a GL run) are explained in [Phase 6](Phase6-rtl-vs-gls/README.md). Standalone: only `gpio_mgmt` finished inside my time limit and it matches. The other six did not give a result in 15 or 40 minutes because the gate-level management core is very large. They are recorded as not completed, not as mismatches.

## 9 · 🐞 Debugging notes

| # | Problem | Fix |
|---|---|---|
| 1 | `zicsr` extension error | `-march=rv32i_zicsr` |
| 2 | Missing SRAM model and gate-level blocks | symlink, hybrid include list |
| 3 | Duplicate module definitions | removed duplicates, comparing **full paths** |
| 4 | Netlist has no power pins | added 8 power ports to the copy |
| 5 | `Could not find variable i` in 4 testbenches | declaration moved above the first task |
| 6 | Missing standalone files | symlinks, leftover line commented, `RAM128` and `RAM256` added |
| 7 | Standalone GLS runs very long | background run with time limits, 6 tests recorded as not completed |

Details: [Phase 7](Phase7-debugging/README.md).

## 10 · 💻 Commands used

### Git

| Command | What it does |
|---|---|
| `git add .` | marks all changes to be saved |
| `git commit -m "message"` | saves a snapshot with a description |
| `git pull --no-rebase` | gets new commits before pushing |
| `git push origin main` | uploads to GitHub |
| `git mv <old> <new>` | moves a file or folder and tells git |
| `git status --short` | short list of changes |

### Linux

| Command | What it does |
|---|---|
| `cd`, `ls -lh`, `cat` | move around, list with sizes, print a file |
| `grep -n / -c / -iE` | find text with line numbers, count matches, ignore case |
| `sed -i 's/old/new/'` | edit a file in place (`-i.bak` keeps a backup) |
| `awk '!s[$NF]++'` | keep only the first line for each file path |
| `find <dir> -name "x"` | find a file by name |
| `ln -sf <target> <link>` | make a shortcut (symlink) instead of copying |
| `cp`, `mv`, `mkdir -p` | copy, move, create folders |
| `diff -u a b` | show exactly what changed between two files |
| `tee file` | show output on screen and save it |
| `source file` | load variables into the terminal |
| `nohup ... &` | run in the background |
| `timeout <s> <cmd>` | stop a command after a time limit |
| `ps -eo etime,cmd` | see how long a process has been running |
| `du -sh` | size of a folder |

### Build and simulation

| Command | What it does |
|---|---|
| `make clean` | delete old build files |
| `make SIM=GL GCC_PREFIX=riscv64-unknown-elf` | build firmware, compile with `-DGL`, run the gate-level test |
| `make SIM=RTL ...` | same test in RTL (used to make the RTL waveforms) |
| `gtkwave file.vcd -a view.gtkw` | open a waveform with a saved signal list |

## 11 · ⚠️ Open items, checklist and evidence

**Open items**
- Six standalone tests (`mem`, `uart`, `spi_master`, `timer`, `irq`, `debug`) did not finish inside the time limit. `mem`, `uart` and `spi_master` pass in Caravel GLS. Re-running them with a longer limit is the next step.
- `pll` and `sysctrl` fail in RTL **and** GLS. The cause is not confirmed. My guess is the newer toolchain (GCC 13, newer `iverilog`), which can be tested with the course's original compiler.
- Timing GLS with SDF (`GL_SDF`) was not part of the task and was not run.

**Checklist**
- [x] Gate-level netlist integrated correctly
- [x] Makefile modified (existing flow extended)
- [x] All standalone tests executed using GLS (6 of 7 hit the time limit, see Phase 3)
- [x] All Caravel tests executed using GLS
- [x] GLS results match RTL results (Caravel 12 of 12)
- [x] GTKWave visualization completed
- [x] Documentation uploaded

**Evidence index**

| Evidence | Location |
|---|---|
| Netlist and cell check | [`Phase1.../evidence`](Phase1-netlist-integration/evidence/) |
| Settings, include lists, first GLS log | [`Phase2.../evidence`](Phase2-makefile-modification/evidence/) |
| Standalone logs and summary | [`Phase3.../evidence`](Phase3-standalone-gls/evidence/) |
| Caravel logs, testbench diffs, summary | [`Phase4.../evidence`](Phase4-caravel-gls/evidence/) |
| Waveforms and GTKWave view | [`Phase5.../evidence`](Phase5-gtkwave/evidence/) |
| RTL vs GLS table and RTL logs | [`Phase6.../evidence`](Phase6-rtl-vs-gls/evidence/) |
| Debugging files | [`Phase7.../evidence`](Phase7-debugging/evidence/) |

## 12 · 💡 What I learned

- RTL and gate-level are two views of the same design, and GLS is the check that they agree.
- Only the block under test needs to be gate-level. The rest can stay RTL.
- Most of GLS is plumbing: file lists, cell models and power pins.
- A test that fails in both RTL and GLS points to the test or the setup, not to the netlist.
- A newer toolchain breaks old projects in small ways, so I read the first error and fix its kind.

## 🔭 What I would do next

1. Re-run `pll` and `sysctrl` with the course's original compiler.
2. Run timing GLS with SDF.
3. Use this flow as the base for full-chip validation.

<div align="center">

**Week 5 complete · gate-level wrapper simulated · Caravel 12 of 12 match RTL**

</div>
## 🔄 Update — 1 Dec 2026

The standalone GLS of `mem`, `uart` and `spi_master` was re-run in the background with an 8-hour limit. All three finished and **PASS** (the testbench printed its `Monitor: ... passed` line). So standalone GLS is now **4 PASS** (`gpio_mgmt`, `mem`, `uart`, `spi_master`). `timer`, `irq` and `debug` were not re-run, because they time out in RTL too, so a timeout there is the expected result. Wherever this README says "not completed" for the first three tests, this update replaces it. Logs: `Phase3-standalone-gls/evidence/tests-standalone_<test>_long.txt`.
