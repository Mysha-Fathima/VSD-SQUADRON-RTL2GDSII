<div align="center">

# 📘 Week 5 · Phase 6 — RTL vs GLS Comparison

### Do the gate-level results match the Week 3 RTL results?

![Phase](https://img.shields.io/badge/phase-6%20of%207-blue?style=for-the-badge) ![Caravel](https://img.shields.io/badge/Caravel%20match-12%2F12-brightgreen?style=for-the-badge) ![Standalone](https://img.shields.io/badge/Standalone%20match-1%20of%207%20confirmed-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 5](../Phase5-gtkwave/README.md) · [Week 5 home](../README.md) · [Phase 7 →](../Phase7-debugging/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [What was kept the same](#2--what-was-kept-the-same) |
| 3 | [Verdict comparison](#3--verdict-comparison) |
| 4 | [Waveform and log comparison](#4--waveform-and-log-comparison) |
| 5 | [Do the outputs match exactly?](#5--do-the-outputs-match-exactly) |
| 6 | [Mismatches and possible reasons](#6--mismatches-and-possible-reasons) |
| 7 | [Commands used](#7--commands-used) |
| 8 | [Evidence and summary](#8--evidence-and-summary) |

---

## 1 · 🎯 Objective

Compare RTL behaviour (Week 3) with gate-level behaviour (Week 5): do the outputs match exactly, were there mismatches, and what could explain them?

## 2 · ⚖️ What was kept the same

Same testbench, same firmware, same expected values, same simulator. Only `user_project_wrapper` changed, from RTL to my gate-level netlist. So any difference would come from the netlist or from my setup.

```mermaid
flowchart LR
    T["Same testbench and firmware"] --> R["RTL wrapper"]
    T --> G["Gate-level wrapper"]
    R --> RV["RTL verdict and RTL vcd"]
    G --> GV["GLS verdict and GL vcd"]
    RV --> C{"Same?"}
    GV --> C
    C -->|yes| OK["Netlist matches RTL"]
    C -->|no| D["Go to Phase 7: debug"]
```

## 3 · 📊 Verdict comparison

**Caravel (12 tests): all 12 match.** Full table in [Phase 4](../Phase4-caravel-gls/README.md).

| Group | Tests | Match |
|---|---|---|
| Both PASS | 10 | ✅ |
| Both FAIL (`pll`, `sysctrl`) | 2 | ✅ |
| Different | 0 | ✅ |

**Standalone (7 tests):** only 1 finished, see [Phase 3](../Phase3-standalone-gls/README.md).

| Group | Tests | Match |
|---|---|---|
| Both PASS | 1 | ✅ |
| Both FAIL (timeout) | 0 confirmed | – |
| Not completed in the GLS time limit | 6 | not comparable |

## 4 · 🌊 Waveform and log comparison

| Test | RTL result | GLS result | RTL vcd | GL vcd | Waveform behaviour |
|---|---|---|---|---|---|
| gpio_mgmt | `Test Mgmt GPIO (RTL) Passed` | `Test Mgmt GPIO (GL) Passed` | 32K | 32K | same `gpio` pulses |
| pll | `Test PLL Failed` | `Test PLL Failed` | 488K | 508K | same `checkbits` steps `A040`, `A041`, `A042`, same count (`ucount = 12`) |

**📸 SS 6.1 — table printed by the comparison command**

<img width="877" height="92" alt="image" src="https://github.com/user-attachments/assets/4aef6b4e-3f64-4905-a2c3-673f94301921" />


**📸 SS 6.2 — RTL log lines (`Passed` and `Failed`)**

<img width="1006" height="55" alt="image" src="https://github.com/user-attachments/assets/3fb5f942-98f8-4f2d-ab01-aae1809279f4" />


## 5 · ❓ Do the outputs match exactly?

Yes, for every test I compared. The verdict lines match, and for the two tests I checked in the waveform, the signals change in the same order.

## 6 · 🔍 Mismatches and possible reasons

No functional mismatch in any Caravel test. Small differences I noticed:

| Observation | Explanation |
|---|---|
| GL `.vcd` slightly larger (508K vs 488K for `pll`) | the gate-level wrapper adds internal cell nets that get written to the file |
| `sysctrl` prints `(RTL)` in a GL run | the text is fixed inside the testbench, it does not detect the mode |
| `pll` and `sysctrl` fail in both | the same failures exist in my Week 3 RTL runs, so they come from the test or the toolchain, not from the netlist |

**Possible reasons for a mismatch (if it had happened) and how I excluded them:**

| Reason | How I excluded it |
|---|---|
| Missing or wrong cell models | all 36 cells have models, and the compile shows no `Unknown module` |
| Timing | I ran functional GLS (`-DFUNCTIONAL`, unit delay), so no timing difference exists. SDF mode was not part of this task |
| Power pins | 8 power ports were added to the wrapper copy |
| Hybrid setup | only the wrapper is gate-level, so the rest of Caravel behaves as in RTL |
| `x` values at the start | they appear in RTL and GL waveforms alike |

## 7 · 💻 Commands used

| Command | What it does |
|---|---|
| `make SIM=RTL ...` and `make SIM=GL ...` | run the same test in both modes |
| `grep -h "Monitor:.*\(Passed\|Failed\)" <log> \| tail -1` | takes the verdict line from a log |
| `du -h <file> \| cut -f1` | size of a waveform |
| `{ echo header; for ...; done; } \| tee table.txt` | builds the comparison table and saves it |
| `sed -i '/pattern/ s/^/#/' includes.rtl.caravel` | comments out missing numbered files in the RTL list |
| `grep -v '^ *#' list \| grep -q name \|\| echo '-v ...' >> list` | adds `debug_regs.v` only if no active line has it |

**RTL list fix:** to remake the RTL waveforms I had to comment out the numbered `gpio_defaults_block_*.v` lines and add `debug_regs.v` to `includes.rtl.caravel`.

## 8 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `rtl_vs_gls_table.txt`, `rtl_caravel_gpio_mgmt.txt`, `rtl_caravel_pll.txt`, `includes.rtl.caravel`

**✅ Checklist**
- [x] Verdicts compared for all Caravel tests
- [x] Waveforms compared for 2 tests
- [x] Differences explained
- [x] Standalone comparison filled in

**💡 What I learned:** matching a failure is as valuable as matching a pass, because it shows the netlist reproduces the RTL behaviour, good or bad.

**📝 Summary:** for all 12 Caravel tests the gate-level result equals the RTL result, and the two waveforms I checked behave the same. The only differences are file size and extra cell signals, which are expected. Standalone: only `gpio_mgmt` finished and it matches, the other six hit my time limit and are not compared.
## 🔄 Update — 1 Dec 2026

The standalone GLS of `mem`, `uart` and `spi_master` was re-run in the background with an 8-hour limit. All three finished and **PASS** (the testbench printed its `Monitor: ... passed` line). So standalone GLS is now **4 PASS** (`gpio_mgmt`, `mem`, `uart`, `spi_master`). `timer`, `irq` and `debug` were not re-run, because they time out in RTL too, so a timeout there is the expected result. Wherever this README says "not completed" for the first three tests, this update replaces it. Logs: `Phase3-standalone-gls/evidence/tests-standalone_<test>_long.txt`.
