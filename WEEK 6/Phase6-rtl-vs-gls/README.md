<div align="center">

# ⚖️ Week 6 · Phase 6 — RTL vs GLS Validation

### Is the behaviour the same before and after implementation?

![Phase](https://img.shields.io/badge/phase-6%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Match](https://img.shields.io/badge/RTL%20vs%20GLS-match-brightgreen?style=for-the-badge) ![Mismatch](https://img.shields.io/badge/mismatch%20found-1%20(testbench)-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 1 Dec 2026 · **Block:** `clock_div`
· [← Phase 5](../Phase5-waveforms/README.md) · [Week 6 home](../README.md) · [Phase 7 →](../Phase7-debugging/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [Comparison](#3--comparison) |
| 4 | [The mismatch I found](#4--the-mismatch-i-found) |
| 5 | [Commands used](#5--commands-used) |
| 6 | [Evidence and summary](#6--evidence-and-summary) |

---

## 1 · 🎯 Objective

Check that functional correctness is preserved and that there is no mismatch between the RTL expectation and the GLS result. If there is a mismatch, find the root cause and fix it.

## 2 · 📊 Results at a glance

| Check | Result |
|---|---|
| RTL result | 3 / 3 PASS |
| GLS result | 3 / 3 PASS |
| Edge counts identical | ✅ yes (100, 67, 50) |
| Waveform shape | same `out`, `resetb`, `N` behaviour |
| Mismatch | 1 on the first run, caused by the **testbench**, fixed |

## 3 · 📋 Comparison

| N | Expected | RTL edges | GLS edges | RTL | GLS | Match |
|---|---|---|---|---|---|---|
| 2 | 100 | 100 | 100 | ✅ | ✅ | ✅ |
| 3 | 66 (±1) | 67 | 67 | ✅ | ✅ | ✅ |
| 4 | 50 | 50 | 50 | ✅ | ✅ | ✅ |

(N = 3 gives 67 against 66.67 expected, which is within ±1.)

```bash
grep Monitor rtl_run.log
grep Monitor gl_run.log
```

**📸 SS 6.1 — RTL and GLS Monitor lines together**

<img width="1229" height="257" alt="image" src="https://github.com/user-attachments/assets/d6908a6d-58b6-468c-88ac-cc6e910a0f58" />

<img width="1090" height="363" alt="image" src="https://github.com/user-attachments/assets/01d42a67-008d-4086-97a3-288075a4cd16" />

## 4 · 🐛 The mismatch I found

On my first run, **RTL N = 2 gave `edges=0 (FAIL)` while GLS gave 100**. N = 3 and N = 4 passed in both.

| Step | Finding |
|---|---|
| Observation | only the first RTL run failed |
| Root cause | my testbench started with `resetb = 0`. The RTL reset is **asynchronous** (`negedge resetb`) and needs a falling edge, but none happened for the first run. Gate-level flops reacted to the level, so GLS worked |
| Proof | N = 3 and N = 4 passed, because `resetb` had gone 1 → 0 before them |
| Fix | `sed -i 's/reg in = 0, resetb = 0;/reg in = 0, resetb = 1;/' tb.v` |
| After the fix | RTL and GLS both pass 3 / 3 |

So the mismatch was in the **testbench**, not in the design or the netlist.

**📸 SS 6.2 — first RTL run with N = 2 FAIL**

<img width="1021" height="173" alt="image" src="https://github.com/user-attachments/assets/2e631e53-cc7f-46bc-813c-49992cb315b3" />


## 5 · 💻 Commands used

| Command | What it does |
|---|---|
| `grep Monitor rtl_run.log gl_run.log` | compares the verdict lines |
| `sed -i 's/old/new/' tb.v` | fixes the testbench in place |
| `diff rtl_run.log gl_run.log` | shows any difference between the two logs |

## 6 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `rtl_run.log`, `gl_run.log`

**✅ Checklist**
- [x] Functional correctness preserved
- [x] No mismatch between RTL and GLS after the fix
- [x] Mismatch root cause identified and resolved

---
**💡 What I learned:** a failure in only one simulation is a hint to look at the testbench and its reset, not only at the design.

---
**📝 Summary:** RTL and GLS give identical results for N = 2, 3 and 4. The only mismatch came from my testbench starting with `resetb = 0`, and starting it at 1 fixed it.
