<div align="center">

# 🏗️ Week 6 · Phase 2 — RTL-to-GDS Implementation (ORFS)

### Set up the OpenROAD flow for `clock_div` and run it from RTL to GDS at 100 MHz

![Phase](https://img.shields.io/badge/phase-2%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Clock](https://img.shields.io/badge/clock-100%20MHz-orange?style=for-the-badge) ![Timing](https://img.shields.io/badge/WNS-0.00%20MET-brightgreen?style=for-the-badge) ![Cells](https://img.shields.io/badge/cells-134-lightgrey?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 30 Nov 2026 · **Block:** `clock_div`
· [← Phase 1](../Phase1-block-selection/README.md) · [Week 6 home](../README.md) · [Phase 3 →](../Phase3-implementation-outputs/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [ORFS set-up and RTL organisation](#3--orfs-set-up-and-rtl-organisation) |
| 4 | [Clock constraint](#4--clock-constraint) |
| 5 | [Running the flow](#5--running-the-flow) |
| 6 | [Stage by stage evidence](#6--stage-by-stage-evidence) |
| 7 | [Commands used](#7--commands-used) |
| 8 | [Evidence and summary](#8--evidence-and-summary) |

---

## 1 · 🎯 Objective

Set up the ORFS flow for the chosen block, organise the RTL files, apply a 100 MHz clock constraint and run the complete RTL-to-GDS flow.

## 2 · 📊 Results at a glance

| Check | Result |
|---|---|
| Flow completed up to GDS | ✅ yes |
| Clock | 10 ns on port `in` = **100 MHz** |
| Timing | WNS 0.00, TNS 0.00, all slacks MET |
| Synthesis area / cells | 1338.78 µm² · 134 cells · 46.45% flip-flops |
| Final design area | 1511 µm² at 36% utilization |
| Antenna violations | 0 net, 0 pin |

```mermaid
flowchart LR
    A["clock_div.v"] --> B["Synthesis"]
    B --> C["Floorplan"]
    C --> D["Placement"]
    D --> E["CTS"]
    E --> F["Routing"]
    F --> G["Fill"]
    G --> H["6_final.gds"]
```

## 3 · 🗂️ ORFS set-up and RTL organisation

ORFS needs the RTL in `designs/src/<name>/` and a config folder in `designs/sky130hd/<name>/`.

```bash
cd ~/OpenROAD-flow-scripts/flow
mkdir -p designs/src/clock_div designs/sky130hd/clock_div
cp ~/work/vsdsquadron-soc/caravel/verilog/rtl/clock_div.v designs/src/clock_div/
```

**config.mk** ([`evidence/config.mk`](evidence/config.mk))
```make
export DESIGN_NICKNAME = clock_div
export DESIGN_NAME = clock_div
export PLATFORM = sky130hd
export VERILOG_FILES = $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/clock_div.v
export SDC_FILE = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc
export CORE_UTILIZATION = 30
export PLACE_DENSITY_LB_ADDON = 0.20
export VERILOG_DEFINES = -DCLK_DIV=2
```

| Setting | Why |
|---|---|
| `CORE_UTILIZATION = 30` | 30% of the core is filled with cells, which leaves room for routing |
| `PLACE_DENSITY_LB_ADDON = 0.20` | lets placement spread cells a little |
| `VERILOG_DEFINES = -DCLK_DIV=2` | gives Yosys the macro that `defines.v` would give (only one file was copied) |

**📸 SS 2.1 — folders, RTL copied, config.mk**

<img width="1090" height="585" alt="image" src="https://github.com/user-attachments/assets/7ab2cccf-5520-4b6b-b945-7ab5b71bef01" />


## 4 · ⏱️ Clock constraint

[`evidence/constraint.sdc`](evidence/constraint.sdc)
```tcl
create_clock -name in -period 10 [get_ports in]
```

10 ns period = **100 MHz**, on the port `in`.

**📸 SS 2.2 — constraint.sdc**

<img width="1090" height="192" alt="image" src="https://github.com/user-attachments/assets/f22b9f8d-f654-4bcb-ab68-658c1a2aebfd" />

## 5 · ▶️ Running the flow

```bash
cd ~/OpenROAD-flow-scripts/flow
nohup nice -n 5 make DESIGN_CONFIG=./designs/sky130hd/clock_div/config.mk YOSYS_EXE=$(which yosys) > ~/work/week6_orfs.log 2>&1 &
```

| Part | Meaning |
|---|---|
| `nohup ... &` | runs in the background |
| `nice -n 5` | low priority, so other jobs are not slowed |
| `YOSYS_EXE=$(which yosys)` | uses the Yosys from oss-cad-suite |
| `> file 2>&1` | saves output and errors in one log |

**📸 SS 2.3 — flow finished and the results folder with `6_final.gds`**

<img width="1090" height="230" alt="image" src="https://github.com/user-attachments/assets/4ccbd474-c68f-467e-969c-668451516d43" />



## 6 · 🔬 Stage by stage evidence

| Stage | What happens | Result file | Log in [`evidence/logs/`](evidence/logs/) |
|---|---|---|---|
| Synthesis | RTL → sky130 gates | `1_2_yosys.v` | `1_2_yosys.log` |
| Floorplan | die, core, power grid | `2_floorplan.odb` | `2_1_floorplan.log`, `2_4_floorplan_pdn.log` |
| Placement | cells placed | `3_place.odb` | `3_3_place_gp.log`, `3_4_place_resized.log` |
| CTS | clock tree | `4_cts.odb` | `4_1_cts.log` |
| Routing | wires | `5_route.odb` | `5_1_grt.log`, `5_2_route.log` |
| Fill | filler cells | `6_1_fill.odb` | `6_1_fill.log` |
| GDS | final layout | `6_final.gds` | `6_report.log` |

### 6.1 Synthesis report
Chip area **1338.78 µm²**, of which **621.85 µm² (46.45%)** is sequential (flip-flops). Total **134 cells**. File: [`reports/synth_stat.txt`](evidence/reports/synth_stat.txt).

**📸 SS 2.4 — synthesis report**

<img width="1090" height="633" alt="image" src="https://github.com/user-attachments/assets/f1da4c02-f781-4bed-b521-c1426379f6ee" />


### 6.2 Floorplan output
Report: [`reports/2_floorplan_final.rpt`](evidence/reports/2_floorplan_final.rpt), log: `2_1_floorplan.log`.

**📸 SS 2.5 — floorplan log or report**

<img width="1455" height="425" alt="image" src="https://github.com/user-attachments/assets/f2812009-27c9-4914-bd97-c2a5d87f637a" />


### 6.3 Placement result
Report: [`reports/3_detailed_place.rpt`](evidence/reports/3_detailed_place.rpt).

| Placement picture |
|---|
| ![placement](evidence/reports/final_placement.webp) |

**📸 SS 2.6 — placement log or report**

<img width="1547" height="437" alt="image" src="https://github.com/user-attachments/assets/cd98b322-dd88-4d3b-bb74-a07b0c06ba4c" />


### 6.4 CTS log
Log: [`logs/4_1_cts.log`](evidence/logs/4_1_cts.log), report: [`reports/4_cts_final.rpt`](evidence/reports/4_cts_final.rpt). The block makes its own divided clock, so the clock tree is worth a look.

| Clock tree picture |
|---|
| ![cts](evidence/reports/cts_default_in_layout.webp) |

**📸 SS 2.7 — CTS log**

<img width="1823" height="311" alt="image" src="https://github.com/user-attachments/assets/eb933433-368c-46b0-b774-088bddf7e545" />


### 6.5 Routing completion
- Final design area **1511 µm²** at **36% utilization**.
- Antenna check: **0 net violations, 0 pin violations**.
- DRC report: [`reports/5_route_drc.rpt`](evidence/reports/5_route_drc.rpt).

| Routing picture |
|---|
| ![routing](evidence/reports/final_routing.webp) |

**📸 SS 2.8 — routing completion (antenna and DRC lines)**

<img width="1902" height="146" alt="image" src="https://github.com/user-attachments/assets/4b86c8b3-eadf-4a71-b3a4-655d20e074a9" />


### 6.6 Timing at 100 MHz ([`reports/6_finish.rpt`](evidence/reports/6_finish.rpt))

| Metric | Value |
|---|---|
| WNS | 0.00 |
| TNS | 0.00 |
| Worst slacks | 3.78 ns and 0.42 ns, both **MET** |

No path is late, so the block meets 100 MHz.

### 6.7 Final GDS
`6_final.gds` (465 KB) was generated. See [Phase 3](../Phase3-implementation-outputs/README.md).

## 7 · 💻 Commands used

| Command | What it does |
|---|---|
| `mkdir -p a b` | creates folders (no error if they exist) |
| `cp file dir/` | copies the RTL and results |
| `cat > file << 'EOF'` | writes a file from the text up to `EOF` |
| `export PATH=/folder:$PATH` | puts a folder first in the command search list |
| `make DESIGN_CONFIG=<config.mk>` | runs the whole ORFS flow |
| `nohup nice -n 5 ... &` | background run with low priority |
| `which yosys` / `$(which yosys)` | finds a tool / uses its path in another command |
| `tail -5 log` | shows the last 5 log lines |
| `grep -iE "design area\|utilization" logs/6_report.log` | final area and utilization |
| `grep -iE "violation\|antenna" logs/5_2_route.log` | antenna check |
| `grep -rEi "wns\|tns\|slack" reports logs` | timing numbers |
| `rm -rf results/... logs/...` | clears an old run before re-running |

## 8 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `config.mk`, `constraint.sdc`, `logs/`, `reports/`

**✅ Checklist**
- [x] ORFS set up and RTL organised
- [x] 100 MHz clock constraint applied
- [x] Synthesis report, floorplan, placement, CTS log and routing completion collected
- [x] Final GDS generated

---
**💡 What I learned:** setting up a new design in ORFS is mostly two small files, `config.mk` and `constraint.sdc`. The errors came from the environment (Python, Yosys path, macro), not from the flow.

---
**📝 Summary:** I ran the full ORFS flow on `clock_div` at 100 MHz. It produced 134 cells, 0 antenna violations, timing met (WNS 0.00) and a final GDS. Three set-up errors on the way are in [Phase 7](../Phase7-debugging/README.md).
