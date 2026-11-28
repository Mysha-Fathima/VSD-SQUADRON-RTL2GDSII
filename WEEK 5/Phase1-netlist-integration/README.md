<div align="center">

# 📘 Week 5 · Phase 1 — Prepare the Gate-Level Netlist

### Which netlist do I simulate, and is it ready for GLS?

![Phase](https://img.shields.io/badge/phase-1%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Cells](https://img.shields.io/badge/sky130%20cells%20used-36-lightgrey?style=for-the-badge) ![Models](https://img.shields.io/badge/cell%20models%20found-36%2F36-brightgreen?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026 · **Block:** `user_project_wrapper`
· [Week 5 home](../README.md) · [Phase 2 →](../Phase2-makefile-modification/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [How I chose the netlist](#3--how-i-chose-the-netlist) |
| 4 | [How I checked it is simulation-ready](#4--how-i-checked-it-is-simulation-ready) |
| 5 | [Dependencies](#5--dependencies) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Evidence and summary](#7--evidence-and-summary) |

---

## 1 · 🎯 Objective

Find the Week 4 netlist I will simulate instead of the RTL, make sure every cell in it has a simulation model, and confirm it is ready for gate-level simulation.

## 2 · 📊 Results at a glance

| Question | Answer |
|---|---|
| Netlist used | `WEEK 4/Phase5-gate-level-outputs/evidence/netlists/6_final.v` |
| Copy in this week | [`evidence/6_final.v`](evidence/6_final.v) (63 KB) |
| Top module | `user_project_wrapper` |
| Different sky130 cells used | **36** ([`cells_used.txt`](evidence/cells_used.txt)) |
| Models for those cells | all 36 found in `sky130_fd_sc_hd.v` (1524 modules) |
| Timing file (SDF) | not used, functional GLS |

```mermaid
flowchart LR
    A["Week 4 ORFS run"] --> B["6_final.v final netlist"]
    B --> C{"Top module is user_project_wrapper?"}
    C -->|yes| D{"All 36 cells have models?"}
    D -->|yes| E["Ready for GLS"]
    C -->|no| F["Wrong file"]
    D -->|no| G["Add missing cell models"]
```

## 3 · 🧭 How I chose the netlist

ORFS writes the design out at several stages. I used the **final netlist (`6_final.v`)** because:

1. It is the last stage of the flow, so it is closest to what would really be built.
2. It is the gate-level output I already documented in Week 4.
3. It has the same module name and ports as the RTL wrapper, so it can replace the RTL in the Week 3 tests.

## 4 · 🔍 How I checked it is simulation-ready

| Check | What I did | Result |
|---|---|---|
| Right top module | looked at the first `module` line | `user_project_wrapper` ✅ |
| Cells used | listed every `sky130_fd_sc_hd__*` name in the netlist | 36 different cells ✅ |
| Cell models | searched each name in `sky130_fd_sc_hd.v` | all 36 found ✅ |
| Format | plain gate-level Verilog, 63 KB | ✅ |

**📸 SS 1.1 — netlist path and first `module` line**

<img width="1090" height="160" alt="image" src="https://github.com/user-attachments/assets/72f0f7fc-50ac-47dc-9157-927d0ab76e8f" />

<img width="1098" height="184" alt="image" src="https://github.com/user-attachments/assets/06cf6b06-8816-4e88-ba5a-a964b7fa09a3" />

**📸 SS 1.2 — the 36 cells and the check that all have models**

<img width="1090" height="294" alt="image" src="https://github.com/user-attachments/assets/23955b8e-2f08-4c36-b128-a178e4c6b28a" />

<img width="1090" height="310" alt="image" src="https://github.com/user-attachments/assets/11bc0e94-6a13-4602-8251-7f3b8256f620" />

## 5 · 📦 Dependencies

| Dependency | Source | Used for |
|---|---|---|
| Standard cell models | `sky130_fd_sc_hd.v`, `primitives.v` (PDK) | every gate in the netlist |
| IO and HVL models | `sky130_fd_io`, `sky130_fd_sc_hvl` (PDK) | the rest of the Caravel chip |
| SRAM model | `sky130_sram_2kbyte_1rw1r_32x512_8.v` (PDK) | memory in the SoC |

The PDK itself is installed in [Phase 2](../Phase2-makefile-modification/README.md).

> ⚠️ I noticed that the ORFS netlist has **no power pins** (`vccd1`, `vssd1`, ...). Caravel connects them in simulation, so I had to add them. See [Phase 7](../Phase7-debugging/README.md).

## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `ls -lh <file>` | shows the file size |
| `grep -m1 "^module" <netlist>` | prints the first module line, to confirm the top module |
| `grep -o "sky130_fd_sc_hd__[a-z0-9_]*" <netlist> \| sort -u` | lists every different cell name |
| `wc -l` | counts lines (number of cells) |
| `grep -c "module <cell>" sky130_fd_sc_hd.v` | checks a cell model exists |
| `cp` | copies the netlist into the Week 5 evidence folder |

## 7 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `6_final.v`, `netlist_check.txt`, `cells_used.txt`

**✅ Checklist**
- [x] Correct netlist identified
- [x] All 36 cells have models
- [x] Netlist copied into Week 5 evidence
- [x] Reason for the choice written down

---
**💡 What I learned:** the netlist alone is not enough. Each gate is a cell name, and the simulator needs a Verilog model for every one of them.

---
**📝 Summary:** I used the final ORFS netlist `6_final.v` of `user_project_wrapper`. It uses 36 sky130 cells and all have models in the library, so it is ready to be plugged into the verification flow in Phase 2.
