<div align="center">

# 📘 Week 5 · Phase 5 — GTKWave Visualization

### Looking at the gate-level waveforms

![Phase](https://img.shields.io/badge/phase-5%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Tests](https://img.shields.io/badge/tests%20viewed-2-lightgrey?style=for-the-badge) ![Viewer](https://img.shields.io/badge/viewer-GTKWave%204.0-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 4](../Phase4-caravel-gls/README.md) · [Week 5 home](../README.md) · [Phase 6 →](../Phase6-rtl-vs-gls/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Tests chosen](#2--tests-chosen) |
| 3 | [How I opened the waveforms](#3--how-i-opened-the-waveforms) |
| 4 | [Key signals](#4--key-signals) |
| 5 | [What the waveforms show](#5--what-the-waveforms-show) |
| 6 | [Proof that it is gate-level](#6--proof-that-it-is-gate-level) |
| 7 | [Things that are not errors](#7--things-that-are-not-errors) |
| 8 | [Commands used](#8--commands-used) |
| 9 | [Evidence and summary](#9--evidence-and-summary) |

---

## 1 · 🎯 Objective

Open the `.vcd` of a gate-level run in GTKWave, check that it shows real test activity, identify at least 3 key signals, and confirm the behaviour is correct.

## 2 · 📊 Tests chosen

| Test | Why | Files |
|---|---|---|
| `gpio_mgmt` | a PASS test | [`GL`](evidence/GL-gpio_mgmt.vcd) · [`RTL`](evidence/RTL-gpio_mgmt.vcd) |
| `pll` | a FAIL test, to show GLS fails the same way as RTL | [`GL`](evidence/GL-pll.vcd) · [`RTL`](evidence/RTL-pll.vcd) |

## 3 · ▶️ How I opened the waveforms

```mermaid
flowchart LR
    A["make SIM=GL"] --> B["GL-test.vcd"]
    C["make SIM=RTL"] --> D["RTL-test.vcd"]
    D --> E["GTKWave: pick signals, save view.gtkw"]
    B --> F["GTKWave: open with the same view.gtkw"]
    E --> F
    F --> G["Side by side comparison"]
```

```bash
source ~/work/gls_env.sh
cd $DESIGNS/caravel_mgmt_soc_litex/verilog/dv/tests-caravel/gpio_mgmt
gtkwave RTL-gpio_mgmt.vcd &                    # choose signals, then File > Write Save File
gtkwave GL-gpio_mgmt.vcd -a gpio_view.gtkw &   # GL window with the same signals
```

I saved the signal list ([`gpio_view.gtkw`](evidence/gpio_view.gtkw)) so both windows show **the same signals at the same zoom**. This makes the comparison fair. I did the same for `pll`.

## 4 · 🔑 Key signals

| Signal | What it is | What to look for |
|---|---|---|
| `clock` | testbench clock | solid green block, the design is running |
| `RSTB` | active-low reset | goes high at the start, the chip leaves reset |
| `gpio` | management GPIO the firmware toggles | flat first, then pulses: the test activity |
| `checkbits[15:0]` | value the firmware sends to the testbench | in `pll` steps `A040`, `A041`, `A042` |
| `mprj_io[37:0]` | the 38 user IO pads | driven after the firmware configures them |
| `spivalue[7:0]` | SPI value in the `pll` testbench | changes when the firmware talks over SPI |
| `ucount` | counter in the `pll` testbench | shows `0` and `12`, same count as in the log |

## 5 · 🔬 What the waveforms show

**`gpio_mgmt` (PASS):** in RTL and in GLS, `RSTB` and `clock` start the run, `gpio` stays flat and then toggles at the same points. The two windows look the same, so the gate-level wrapper drives the pins like the RTL.

**📸 SS 5.1 — `gpio_mgmt` RTL and GL side by side (window titles visible)**
<img width="1090" height="702" alt="image" src="https://github.com/user-attachments/assets/5f201c73-d766-4bdf-b820-434207de1dd1" />

<img width="1090" height="646" alt="image" src="https://github.com/user-attachments/assets/b2b1dbbd-6cbd-49cd-ad9a-ce5c5ec573a5" />

<img width="1090" height="360" alt="image" src="https://github.com/user-attachments/assets/ef08b426-8bc9-40a6-9bc9-dd12496aaa96" />

**`pll` (FAIL, same as Week 3):** both runs show `checkbits` going `A040` → `A041` → `A042` at the same time (about 450 to 520 µs) and the same `ucount` values. Both end in `Monitor: Test PLL Failed`.

**📸 SS 5.2 — `pll` RTL waveform**

<img width="1090" height="690" alt="image" src="https://github.com/user-attachments/assets/940f2db4-d98e-49a2-86fe-f78e45451a80" />


**📸 SS 5.3 — `pll` GL waveform**

<img width="1090" height="711" alt="image" src="https://github.com/user-attachments/assets/f38991f7-4a82-400e-886a-96d44b438a17" />


## 6 · 🧱 Proof that it is gate-level

The GL file contains many more signals than the RTL file for the same test, because the gate-level wrapper adds its internal cell nets:

| `pll` waveform | Signals in file |
|---|---|
| RTL | 19,080 signals (31,670 facs) |
| GL | 23,825 signals (37,733 facs) |

**📸 SS 5.4 — GTKWave start messages: RTL `Built 19080 signals`, GL `Built 23825 signals`**

<img width="1090" height="242" alt="image" src="https://github.com/user-attachments/assets/146559f0-34b5-4503-8cf8-c2a6deea923d" />


**📸 SS 5.5 — GL window with the `uut` tree opened down to the wrapper, showing sky130 cell instance names**

<img width="594" height="355" alt="image" src="https://github.com/user-attachments/assets/76537e3d-aef5-4860-8c1f-a69b20d3e436" />


## 7 · ℹ️ Things that are not errors

- **Red boxes** on `mprj_io`, `checkbits`, `spivalue`: red means `x` or `z` (not driven yet or floating). Pins look like this until the firmware drives them.
- **`Glycin running without sandbox`** in the terminal: a harmless warning from the Linux image library, unrelated to the simulation.

## 8 · 💻 Commands used

| Command | What it does |
|---|---|
| `make SIM=RTL GCC_PREFIX=riscv64-unknown-elf` | makes the RTL waveform `RTL-<test>.vcd` |
| `make SIM=GL GCC_PREFIX=riscv64-unknown-elf` | makes the GL waveform `GL-<test>.vcd` |
| `gtkwave file.vcd &` | opens a waveform, the `&` keeps the terminal free |
| `gtkwave file.vcd -a view.gtkw &` | opens it with a saved signal list |
| `ls -lh *.vcd` | lists waveform files with sizes |
| `du -sh evidence` | checks the folder size before pushing |

GTKWave steps: click the scope in **SST** → select signals → **Insert** → **View > Zoom Fit** → **File > Write Save File**.

## 9 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `GL-gpio_mgmt.vcd`, `RTL-gpio_mgmt.vcd`, `GL-pll.vcd`, `RTL-pll.vcd`, `gpio_view.gtkw`

**✅ Checklist**
- [x] `.vcd` files opened in GTKWave
- [x] Gate-level activity confirmed
- [x] At least 3 key signals identified (7 listed)
- [x] RTL and GL compared with the same signal list

**💡 What I learned:** saving the signal list and loading it in the second window is the easiest way to compare two runs, and red in a waveform is not always a bug.

**📝 Summary:** I opened the waveforms of one passing and one failing test in RTL and in gate-level mode, with the same signals. The activity matches in both, and the GL file has about 4,700 extra signals, which shows the gate-level netlist is really simulated.
