<div align="center">

# 📦 Week 6 · Phase 3 — Generate Implementation Outputs

### Collect every output of the flow in one place

![Phase](https://img.shields.io/badge/phase-3%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Outputs](https://img.shields.io/badge/outputs-7%20collected-brightgreen?style=for-the-badge) ![GDS](https://img.shields.io/badge/GDSII-465%20KB-lightgrey?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 30 Nov 2026 · **Block:** `clock_div`
· [← Phase 2](../Phase2-rtl2gds-implementation/README.md) · [Week 6 home](../README.md) · [Phase 4 →](../Phase4-gls/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [What each output is](#3--what-each-output-is) |
| 4 | [How I collected them](#4--how-i-collected-them) |
| 5 | [Timing report](#5--timing-report) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Evidence and summary](#7--evidence-and-summary) |

---

## 1 · 🎯 Objective

Collect the synthesized netlist, final netlist, final routed and filled database, DEF, GDSII and the timing report.

## 2 · 📊 Results at a glance

| Output | Description | File | Size |
|---|---|---|---|
| Synthesized netlist | post-synthesis | [`netlists/1_2_yosys.v`](evidence/netlists/1_2_yosys.v) | 28 KB |
| Final netlist | post-routing | [`netlists/6_final.v`](evidence/netlists/6_final.v) | 18 KB |
| Final routed database | after routing | [`database/5_route.odb`](evidence/database/5_route.odb) | – |
| DEF / database | physical layout | [`database/6_final.def`](evidence/database/6_final.def), [`database/6_final.odb`](evidence/database/6_final.odb) | 163 KB, 2.3 MB |
| Filled database | signoff readiness | [`database/6_1_fill.odb`](evidence/database/6_1_fill.odb) | 2.3 MB |
| GDSII | final layout | [`gds/6_final.gds`](evidence/gds/6_final.gds) | 465 KB |
| Timing report | at 100 MHz | [`6_finish_timing_report.rpt`](evidence/6_finish_timing_report.rpt) | – |

## 3 · 🧾 What each output is

| File | In simple words |
|---|---|
| `1_2_yosys.v` | gates right after synthesis, before placement |
| `6_final.v` | final gate-level netlist after routing, used for GLS in [Phase 4](../Phase4-gls/README.md) |
| `5_route.odb` | the OpenROAD database right after routing |
| `6_final.def` / `6_final.odb` | the final physical layout (cell positions and wires) |
| `6_1_fill.odb` | the routed design with filler cells added, ready for signoff checks |
| `6_final.gds` | the layout file a foundry reads |

## 4 · 📥 How I collected them

```bash
B=~/OpenROAD-flow-scripts/flow/results/sky130hd/clock_div/base
C=~/work/week6_collect
for f in 1_2_yosys.v 6_final.v 6_final.def 6_final.odb 6_1_fill.odb 6_final.gds 6_final.sdc; do cp $B/$f $C/; done
cp $B/5_route.odb $C/
ls -lh $C
```

**📸 SS 3.1 — file list with sizes**

<img width="1090" height="341" alt="image" src="https://github.com/user-attachments/assets/53ca7ff8-071b-449b-82f3-b085b22b9762" />


## 5 · ⏱️ Timing report

From [`6_finish_timing_report.rpt`](evidence/6_finish_timing_report.rpt) (target 100 MHz):

| Metric | Value |
|---|---|
| WNS | 0.00 |
| TNS | 0.00 |
| Worst slacks | 3.78 ns and 0.42 ns, both **MET** |

```bash
grep -rEi "wns|tns|slack" ~/work/week6_collect/reports | head -10
```

**📸 SS 3.2 — timing lines**

<img width="1500" height="225" alt="image" src="https://github.com/user-attachments/assets/e57a273c-fff1-43ff-b369-4ea48343bd30" />


## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `cp $B/file $C/` | copies a result into the collection folder |
| `for f in a b c; do ...; done` | repeats a command for each file name |
| `ls -lh` | lists files with readable sizes |
| `grep -rEi "wns\|tns\|slack" dir` | finds the timing numbers |

## 7 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `netlists/`, `database/`, `gds/`, `6_finish_timing_report.rpt`

**✅ Checklist**
- [x] Synthesized netlist
- [x] Final netlist
- [x] Final routed database
- [x] DEF / database
- [x] Filled database
- [x] GDSII
- [x] Timing report at 100 MHz

---
**💡 What I learned:** every flow stage writes its own file, so I can pick the stage I need. `6_final.v` is the right one for simulation.

---
**📝 Summary:** all required outputs were collected and are in this folder, with the final GDSII at 465 KB and timing met at 100 MHz.
