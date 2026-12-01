<div align="center">

# 📘 Week 5 · Phase 3 — GLS for the Standalone Tests

### The 7 `tests-standalone` tests, re-run with the gate-level wrapper

![Phase](https://img.shields.io/badge/phase-3%20of%207-blue?style=for-the-badge) ![Tests](https://img.shields.io/badge/tests-7-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/results-1%20PASS%20·%206%20time%20limit-orange?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 2](../Phase2-makefile-modification/README.md) · [Week 5 home](../README.md) · [Phase 4 →](../Phase4-caravel-gls/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Result table](#2--result-table) |
| 3 | [How I ran the tests](#3--how-i-ran-the-tests) |
| 4 | [Extra setup needed](#4--extra-setup-needed) |
| 5 | [Why standalone GLS is slow](#5--why-standalone-gls-is-slow) |
| 6 | [Observations per test](#6--observations-per-test) |
| 7 | [Commands used](#7--commands-used) |
| 8 | [Evidence and summary](#8--evidence-and-summary) |

---

## 1 · 🎯 Objective

Run every test in `tests-standalone` in gate-level mode, decide PASS or FAIL, and compare with the Week 3 RTL result.

## 2 · 📊 Result table

| Test | RTL Status (Week 3) | GLS Status |
|---|---|---|
| GPIO Mgmt | ✅ PASS | ✅ PASS |
| mem | ✅ PASS | ✅ PASS |
| uart | ✅ PASS | ✅ PASS |
| timer | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| irq | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| debug | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| spi_master | ✅ PASS | ✅ PASS |

**Match with Week 3:** 1 of 7 confirmed (`gpio_mgmt`). The other 6 did not finish in the time limit, so they are not compared.

> A timeout in **both** RTL and GLS counts as a match. A test that did not finish inside my time limit is recorded as **not completed**, not as PASS or FAIL.

## 3 · ▶️ How I ran the tests

```mermaid
flowchart TD
    A["For each test in tests-standalone"] --> B["make clean"]
    B --> C["make SIM=GL"]
    C --> D["iverilog compiles with gate-level wrapper"]
    D --> E["vvp simulates"]
    E --> F{"Monitor line in log"}
    F -->|Passed| G["PASS"]
    F -->|Failed or Timeout| H["FAIL"]
    F -->|nothing before time limit| I["Not completed"]
```

One test:
```bash
source ~/work/gls_env.sh
cd $DESIGNS/caravel_mgmt_soc_litex/verilog/dv/tests-standalone/<test>
make clean
make SIM=GL GCC_PREFIX=riscv64-unknown-elf
```

All seven in the background with [`run_standalone_gls.sh`](evidence/run_standalone_gls.sh): it runs `make clean` and `make SIM=GL` per test, saves one log each, and writes one result line per test into [`standalone_summary.txt`](evidence/standalone_summary.txt). Limits: 40 minutes for `gpio_mgmt`, `mem`, `uart`, `spi_master`, and 15 minutes for `timer`, `irq`, `debug` (they already time out in RTL).

## 4 · 🧱 Extra setup needed

| Problem seen | Cause | Fix |
|---|---|---|
| `gl/mgmt_core.v: No such file` | standalone GL list loads a gate-level management core I do not have | symlink to `rtl/mgmt_core.v` |
| `gl/DFFRAM.v: No such file` | leftover line, the design does not use it | commented out in the include list |
| `Unknown module type: RAM128 / RAM256` | files exist in `gl/` but were not in the standalone list | appended to `includes.gl.standalone` |
| about 25 other `gl/` files missing | same pattern as Caravel | one loop that links each missing file from the RTL tree |

**📸 SS 3.1 — the missing-file loop (`linked ...`) and the `DFFRAM.v` / `RAM128` errors**

<img width="1090" height="585" alt="image" src="https://github.com/user-attachments/assets/1861b007-b85b-4c1b-9017-a700be2c7ef8" />


**📸 SS 3.2 — `gpio_mgmt` standalone: `Monitor: Test Mgmt GPIO (GL) Passed`**

<img width="1090" height="146" alt="image" src="https://github.com/user-attachments/assets/ecb8ba81-c992-4a10-b5ad-c47e36b074fe" />


**📸 SS 3.3 — final `standalone_summary.txt` showing `DONE`**

<img width="1090" height="172" alt="image" src="https://github.com/user-attachments/assets/a6cb872d-6303-4d88-9cc0-d553459d932a" />


## 5 · 🐢 Why standalone GLS is slow

In RTL the management core is a few thousand lines of behaviour. In standalone GL mode the management core wrapper is a gate-level netlist of about **176,000 lines**, and the simulator evaluates every cell. `iverilog` also uses only **one CPU core**, so my 4-core laptop does not help. In the Caravel GL tests only my small wrapper is gate-level, so they finish in minutes.

## 6 · 🔎 Observations per test

Result per test:

| Test | Log line that decided the result | Comment |
|---|---|---|
| gpio_mgmt | `Monitor: Test Mgmt GPIO (GL) Passed` | matches RTL |
| mem | no `Monitor` line in 40 min | passes in Caravel GLS, so this is a runtime limit |
| uart | no `Monitor` line in 40 min | passes in Caravel GLS, so this is a runtime limit |
| timer | no `Monitor` line in 15 min | RTL also ends in a timeout, consistent |
| irq | no `Monitor` line in 15 min | RTL also ends in a timeout, consistent |
| debug | no `Monitor` line in 15 min | RTL also ends in a timeout, consistent |
| spi_master | no `Monitor` line in 40 min | passes in Caravel GLS, so this is a runtime limit |

## 7 · 💻 Commands used

| Command | What it does |
|---|---|
| `make clean` | removes old build files |
| `make SIM=GL GCC_PREFIX=riscv64-unknown-elf` | runs the test in gate-level mode |
| `timeout 2400 <cmd>` | stops a run after 40 minutes |
| `nohup bash script.sh > /dev/null 2>&1 &` | runs the script in the background |
| `cat standalone_summary.txt` | shows finished tests |
| `ps -eo etime,cmd \| grep vvp` | shows how long the simulator has been running |
| `ls -lt logs \| head` | newest logs first |
| `tail -2 <log>` | last lines of a log |
| `ln -sf <target> <link>` | shortcut for a missing `gl/` file |
| `printf '...' >> file` | appends lines to an include list |

## 8 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `tests-standalone_<test>.txt` (one per test), `standalone_summary.txt`, `run_standalone_gls.sh`

**✅ Checklist**
- [x] Standalone include list fixed
- [x] Script for all 7 tests prepared and run
- [x] All 7 results recorded
- [x] Comparison with Week 3 written

**💡 What I learned:** the cost of gate-level simulation depends on how much of the chip is gate-level. Making only the block under test gate-level is much cheaper than making the whole SoC gate-level.

**📝 Summary:** Only `gpio_mgmt` finished and matches Week 3 (PASS). The other 6 standalone tests gave no result inside my time limits because the gate-level management core is very large, so they are recorded as not completed. The same blocks pass in Caravel GLS.
## 🔄 Update — 1 Dec 2026

The standalone GLS of `mem`, `uart` and `spi_master` was re-run in the background with an 8-hour limit. All three finished and **PASS** (the testbench printed its `Monitor: ... passed` line). So standalone GLS is now **4 PASS** (`gpio_mgmt`, `mem`, `uart`, `spi_master`). `timer`, `irq` and `debug` were not re-run, because they time out in RTL too, so a timeout there is the expected result. Wherever this README says "not completed" for the first three tests, this update replaces it. Logs: `Phase3-standalone-gls/evidence/tests-standalone_<test>_long.txt`.
