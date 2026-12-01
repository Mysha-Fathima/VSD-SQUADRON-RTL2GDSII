<div align="center">

# 📗 Week 6 — Independent Block: RTL → GDS → GLS

### I took one block, `clock_div`, from RTL all the way to GDSII and proved it with gate-level simulation

![Phases](https://img.shields.io/badge/phases-7-blue?style=for-the-badge)
![Flow](https://img.shields.io/badge/flow-OpenROAD%20ORFS-informational?style=for-the-badge)
![Clock](https://img.shields.io/badge/clock-100%20MHz-orange?style=for-the-badge)
![Timing](https://img.shields.io/badge/timing-MET-brightgreen?style=for-the-badge)
![GLS](https://img.shields.io/badge/GLS-3%2F3%20PASS-brightgreen?style=for-the-badge)
![Match](https://img.shields.io/badge/RTL%20vs%20GLS-match-brightgreen?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 30 Nov – 1 Dec 2026
**Block:** `clock_div` (`caravel/verilog/rtl`) · **PDK:** sky130A (`sky130_fd_sc_hd`)
**Repository:** [VSDSquadron SoC](https://github.com/vsdip/vsdsquadron-soc) · branch `add-vsdsquadron-soc-folders`

</div>

---

## 🗂️ Navigation

| Phase | What it covers | Link |
|---|---|---|
| 1 | Block selection and RTL analysis | [Phase 1](Phase1-block-selection/README.md) |
| 2 | RTL-to-GDS implementation with ORFS | [Phase 2](Phase2-rtl2gds-implementation/README.md) |
| 3 | Generated implementation outputs | [Phase 3](Phase3-implementation-outputs/README.md) |
| 4 | Gate-level simulation | [Phase 4](Phase4-gls/README.md) |
| 5 | GTKWave waveform validation | [Phase 5](Phase5-waveforms/README.md) |
| 6 | RTL vs GLS validation | [Phase 6](Phase6-rtl-vs-gls/README.md) |
| 7 | Debugging and insights | [Phase 7](Phase7-debugging/README.md) |

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Environment](#2--environment) |
| 3 | [Results at a glance](#3--results-at-a-glance) |
| 4 | [Flow in one picture](#4--flow-in-one-picture) |
| 5 | [How to reproduce](#5--how-to-reproduce) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Checklist and evidence](#7--checklist-and-evidence) |
| 8 | [What I learned](#8--what-i-learned) |

---

## 1 · 🎯 Objective

Till Week 5 the steps were guided. In Week 6 I chose **one block myself** and took it through the full cycle: understand the RTL, implement it with OpenROAD (RTL → GDS), simulate the final gate-level netlist, check the waveform, and compare it with the RTL.

**Block: `clock_div`**, a programmable clock divider (output = input clock ÷ N). `timer` was my first idea, but it has no separate RTL file in this repo, because it lives inside the generated LiteX management core. `clock_div` is small, has a real hierarchy (`clock_div` → `even`, `odd`), and is easy to check by counting output edges.

**📸 SS 6.1 — hand-drawn block diagram**

<img width="1862" height="1067" alt="image" src="https://github.com/user-attachments/assets/ba486441-3c39-4ebe-bd1d-c839c78865ce" />


## 2 · 🖥️ Environment

| Item | Value |
|---|---|
| Platform | Windows laptop, WSL2 Ubuntu 24.04 (4 threads, 4.8 GB RAM) |
| Physical design | OpenROAD-flow-scripts, OpenROAD 26Q4, platform `sky130hd` |
| Synthesis | Yosys 0.71 (from oss-cad-suite) |
| Simulation | Icarus Verilog (`iverilog`, `vvp`) |
| Waveform | GTKWave 4.0 |
| Clock | 10 ns on port `in` = **100 MHz** |

## 3 · 📊 Results at a glance

| Check | Result |
|---|---|
| RTL → GDS flow (synthesis to GDS) | ✅ completed |
| Timing at 100 MHz | ✅ met (WNS 0.00, TNS 0.00, slacks MET) |
| Synthesis area / cells | 1338.78 µm² · 134 cells · 46.45% flip-flops |
| Final design area | 1511 µm² at 36% utilization |
| Antenna violations after routing | 0 |
| RTL simulation (N = 2, 3, 4) | ✅ 3 / 3 PASS |
| Gate-level simulation (N = 2, 3, 4) | ✅ 3 / 3 PASS |
| RTL vs GLS | ✅ identical edge counts: 100, 67, 50 |

| N | Expected edges of `out` (200 input clocks) | RTL | GLS |
|---|---|---|---|
| 2 | 100 | 100 ✅ | 100 ✅ |
| 3 | 66 (±1) | 67 ✅ | 67 ✅ |
| 4 | 50 | 50 ✅ | 50 ✅ |

**📸 SS 6.2 — RTL and GLS PASS lines**

<img width="735" height="161" alt="image" src="https://github.com/user-attachments/assets/3c1595ae-9f71-494a-a424-f9c677d711cc" />

<img width="1090" height="363" alt="image" src="https://github.com/user-attachments/assets/19fff19c-1613-4bf5-9d6e-0ea972d601c0" />

## 4 · 🔄 Flow in one picture

```mermaid
flowchart LR
    A["clock_div.v + defines.v"] --> B["ORFS config.mk and constraint.sdc"]
    B --> C["Yosys synthesis"]
    C --> D["Floorplan"]
    D --> E["Placement"]
    E --> F["CTS"]
    F --> G["Routing"]
    G --> H["Fill and GDS"]
    H --> I["6_final.v gate-level netlist"]
    I --> J["iverilog with sky130 cell models"]
    A --> K["iverilog RTL simulation"]
    J --> L["GLS result and VCD"]
    K --> M["RTL result and VCD"]
    L --> N["Compare in GTKWave and logs"]
    M --> N
```

## 5 · ▶️ How to reproduce

<details>
<summary><b>Click to expand</b></summary>

**1. Environment**
```bash
wsl -d Ubuntu-24.04
source ~/OpenROAD-flow-scripts/.venv/bin/activate
source ~/tools/oss-cad-suite/environment
source ~/work/gls_env.sh
export PATH=$HOME/OpenROAD-flow-scripts/.venv/bin:$PATH
```

**2. RTL to GDS**
```bash
cd ~/OpenROAD-flow-scripts/flow
make DESIGN_CONFIG=./designs/sky130hd/clock_div/config.mk YOSYS_EXE=$(which yosys)
```

**3. RTL simulation**
```bash
iverilog -g2012 "-DCLK_DIV=3'b010" -o rtl.vvp tb.v clock_div.v
vvp rtl.vvp | grep Monitor
```

**4. Gate-level simulation**
```bash
V=$PDK_ROOT/sky130A/libs.ref/sky130_fd_sc_hd/verilog
iverilog -g2012 -DFUNCTIONAL "-DUNIT_DELAY=#1" -o gl.vvp tb.v 6_final.v $V/primitives.v $V/sky130_fd_sc_hd.v
vvp gl.vvp | grep Monitor
```

**5. Waveform**
```bash
gtkwave clock_div.vcd &
```
</details>

## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `wc -l file` | counts lines of a file |
| `grep -nE "a\|b" file` | finds lines with a or b, with line numbers |
| `grep -rn "word" dir` | searches a word in every file of a folder |
| `sed -n '44,50p' file` | prints only lines 44 to 50 |
| `sed -i 's/old/new/' file` | edits a file in place |
| `mkdir -p`, `cp`, `cp -r` | create folders, copy files, copy folders |
| `cat > file << 'EOF'` | writes a file from the text up to `EOF` |
| `export PATH=/folder:$PATH` | puts a folder first in the command search list |
| `which yosys` / `$(which yosys)` | finds a tool / uses its path inside another command |
| `nohup nice -n 5 ... &` | runs in the background with low priority |
| `make DESIGN_CONFIG=...` | runs the whole ORFS flow |
| `iverilog -g2012 -D... -o x.vvp files` | compiles the design and testbench |
| `vvp x.vvp` | runs the compiled simulation |
| `gtkwave file.vcd &` | opens a waveform |
| `ls -lh`, `du -sh` | sizes of files and folders |
| `git add . / commit / pull --no-rebase / push` | save and upload to GitHub |

## 7 · ⚠️ Checklist and evidence

- [x] One block selected and analysed
- [x] RTL-to-GDS completed with ORFS at 100 MHz
- [x] Synthesized netlist, final netlist, routed and filled database, GDSII, timing report collected
- [x] GLS executed successfully (3 / 3 PASS)
- [x] Waveforms checked in GTKWave (RTL and GL)
- [x] RTL vs GLS compared. The one mismatch was a testbench issue, found and fixed
- [x] Debugging notes written

| Evidence | Location |
|---|---|
| RTL and defines | [`Phase1.../evidence`](Phase1-block-selection/evidence/) |
| ORFS config, SDC, logs, reports | [`Phase2.../evidence`](Phase2-rtl2gds-implementation/evidence/) |
| Netlists, databases, GDS | [`Phase3.../evidence`](Phase3-implementation-outputs/evidence/) |
| Testbench and GLS logs | [`Phase4.../evidence`](Phase4-gls/evidence/) |
| Waveforms (VCD) | [`Phase5.../evidence`](Phase5-waveforms/evidence/) |
| RTL vs GLS logs | [`Phase6.../evidence`](Phase6-rtl-vs-gls/evidence/) |
| Debugging logs | [`Phase7.../evidence`](Phase7-debugging/evidence/) |

## 8 · 💡 What I learned

- A block can fail only because a **small file is missing** (`defines.v` gave the macro `CLK_DIV`).
- Tools are strict in different ways: Yosys accepted `-DCLK_DIV=2`, but `iverilog` needed the sized `3'b010`.
- A GLS pass means the netlist matches the RTL **for my test**, so a good testbench matters.
- An **asynchronous reset** needs a real falling edge, so the testbench must start with `resetb = 1`.
- Most of the work was plumbing: paths, tool locations, defines and PDK cell models.

---

<div align="center">

**Week 6 complete · `clock_div` from RTL to GDS to GLS · RTL and GLS match**

</div>
