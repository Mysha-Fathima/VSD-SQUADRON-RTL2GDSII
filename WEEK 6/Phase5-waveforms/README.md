<div align="center">

# 🌊 Week 6 · Phase 5 — Waveform Validation (GTKWave)

### What does the gate-level `clock_div` look like in a waveform?

![Phase](https://img.shields.io/badge/phase-5%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Signals](https://img.shields.io/badge/key%20signals-4-lightgrey?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 1 Dec 2026 · **Block:** `clock_div`
· [← Phase 4](../Phase4-gls/README.md) · [Week 6 home](../README.md) · [Phase 6 →](../Phase6-rtl-vs-gls/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Results at a glance](#2--results-at-a-glance) |
| 3 | [How I generated and opened the VCD](#3--how-i-generated-and-opened-the-vcd) |
| 4 | [Key signals explained](#4--key-signals-explained) |
| 5 | [Gate-level signal activity](#5--gate-level-signal-activity) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Evidence and summary](#7--evidence-and-summary) |

---

## 1 · 🎯 Objective

Generate a `.vcd` file during GLS, open it in GTKWave, observe the gate-level signals and explain at least three key traces.

## 2 · 📊 Results at a glance

| Item | Value |
|---|---|
| Waveform files | `gl_clock_div.vcd` (gate-level) and `rtl_clock_div.vcd` (RTL, for comparison) |
| Simulated time | about 7.3 µs (N = 2, 3, 4) |
| Key signals explained | `N[2:0]`, `in`, `resetb`, `out` |
| Unknown (X) values on `out` | none seen |

## 3 · 📝 How I generated and opened the VCD

The testbench writes the file with `$dumpfile("clock_div.vcd"); $dumpvars(0, tb);`, so every GLS run makes the VCD.

```bash
gtkwave ~/work/week6_gls/gl/clock_div.vcd &
gtkwave ~/work/week6_gls/rtl/clock_div.vcd &
```

In each window I selected `tb` in the SST tree and added `N[2:0]`, `in`, `resetb`, `out`.

## 4 · 🔎 Key signals explained

| Signal | What I see | Why it matters |
|---|---|---|
| `N[2:0]` | `010` → `011` → `100` | the divide value applied (2, 3, 4) |
| `in` | a solid green block, because it toggles every 5 ns and is too fast to see at this zoom | the 100 MHz reference clock |
| `out` | thick (fast) at the start (N = 2), clearly **thinner** after about 2.4 µs (N = 3), **thinner again** after about 4.9 µs (N = 4) | proves the divide value changes the speed of the output |
| `resetb` | a short low pulse at about 2.4 µs and 4.9 µs | the testbench resets the divider before each test and `out` restarts cleanly |

**📸 SS 5.1 — gate-level waveform with the 4 signals**

<img width="1090" height="863" alt="image" src="https://github.com/user-attachments/assets/b4183668-27f0-41ef-b13e-9ce17b9e4e49" />

**📸 SS 5.2 — RTL waveform with the same signals**

<img width="1090" height="867" alt="image" src="https://github.com/user-attachments/assets/6cd4df2f-7518-419c-8fc9-9857c68a701f" />

## 5 · 🔬 Gate-level signal activity

| RTL | Gate-level |
|---|---|
| inside `dut` I see `even_0` and `odd_0` | inside `dut` I see cells named `_116_`, `_117_`, … (sky130 gate instances) |

Synthesis flattened `even_0` and `odd_0` into gates, so the cell names inside `dut` prove that the netlist is really the design being simulated. `out`, `resetb` and `N` look the same as in the RTL.

## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `$dumpfile("x.vcd"); $dumpvars(0, tb);` | (in `tb.v`) saves all signals to a VCD |
| `gtkwave file.vcd &` | opens a waveform, `&` keeps the terminal free |
| `ls -lh *.vcd` | checks the VCD files exist |

## 7 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `gl_clock_div.vcd`, `rtl_clock_div.vcd`

**✅ Checklist**
- [x] VCD generated during GLS
- [x] Opened in GTKWave
- [x] Gate-level signal activity observed
- [x] GTKWave screenshot
- [x] At least 3 key signals explained (4 explained)

---
**💡 What I learned:** a waveform makes the divider easy to see. The `out` trace gets thinner each time `N` grows. At gate level the names change to `_116_` and similar, but the behaviour stays the same.

---
**📝 Summary:** the gate-level waveform shows `out` slowing down as `N` goes 2 → 3 → 4, with a reset pulse before each step, and it looks the same as the RTL waveform.
