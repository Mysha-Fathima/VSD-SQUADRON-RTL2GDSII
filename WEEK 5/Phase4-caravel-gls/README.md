<div align="center">

# 📘 Week 5 · Phase 4 — GLS for the Caravel Integrated Tests

### The 12 `tests-caravel` tests, re-run with the gate-level wrapper

![Tests](https://img.shields.io/badge/tests-12-blue?style=for-the-badge) ![Pass](https://img.shields.io/badge/GLS%20PASS-10-brightgreen?style=for-the-badge) ![Fail](https://img.shields.io/badge/GLS%20FAIL-2-red?style=for-the-badge) ![Match](https://img.shields.io/badge/match%20with%20RTL-12%2F12-brightgreen?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** November 2026
· [← Phase 3](../Phase3-standalone-gls/README.md) · [Week 5 home](../README.md) · [Phase 5 →](../Phase5-gtkwave/README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Result table](#2--result-table) |
| 3 | [How I ran them](#3--how-i-ran-them) |
| 4 | [What decided each result](#4--what-decided-each-result) |
| 5 | [Testbench fix for 4 tests](#5--testbench-fix-for-4-tests) |
| 6 | [Commands used](#6--commands-used) |
| 7 | [Evidence and summary](#7--evidence-and-summary) |

---

## 1 · 🎯 Objective

Run all Caravel tests with the gate-level `user_project_wrapper` and check that the results match Week 3.

## 2 · 📊 Result table

```mermaid
pie showData
    title Caravel GLS (12 tests)
    "PASS" : 10
    "FAIL (same as RTL)" : 2
```

| Test | RTL Status (Week 3) | GLS Status | Match |
|---|---|---|---|
| user_pass_thru | ✅ PASS | ✅ PASS | ✅ |
| uart | ✅ PASS | ✅ PASS | ✅ |
| sysctrl | ❌ FAIL (timeout) | ❌ FAIL (timeout) | ✅ |
| sram_exec | ✅ PASS | ✅ PASS | ✅ |
| spi_master | ✅ PASS | ✅ PASS | ✅ |
| pullupdown | ✅ PASS | ✅ PASS | ✅ |
| pll | ❌ FAIL | ❌ FAIL | ✅ |
| pass_thru_fix | ✅ PASS | ✅ PASS | ✅ |
| mem | ✅ PASS | ✅ PASS | ✅ |
| hkspi_power | ✅ PASS | ✅ PASS | ✅ |
| gpio_mgmt | ✅ PASS | ✅ PASS | ✅ |
| hkspi | ✅ PASS | ✅ PASS | ✅ |

**10 PASS, 2 FAIL, and all 12 match Week 3, including the two failures.** The extra `pass_thru` test is not in the task table, so I skipped it.

## 3 · ▶️ How I ran them

```mermaid
flowchart TD
    A["Test folder in tests-caravel"] --> B["make clean"]
    B --> C["make SIM=GL"]
    C --> D["firmware compiled to hex"]
    D --> E["iverilog: gate-level wrapper + RTL rest + PDK cells"]
    E --> F["vvp simulation"]
    F --> G["Monitor line, GL-test.vcd"]
```

```bash
source ~/work/gls_env.sh
cd $DESIGNS/caravel_mgmt_soc_litex/verilog/dv/tests-caravel/<test>
make clean
make SIM=GL GCC_PREFIX=riscv64-unknown-elf
```

All tests in a loop with [`run_all_gls.sh`](evidence/run_all_gls.sh): `make clean`, `make SIM=GL`, a 15-minute limit, one log per test in [`evidence/`](evidence/).

**📸 SS 4.1 — summary table printed by the script**

<img width="1090" height="893" alt="image" src="https://github.com/user-attachments/assets/270a0e64-4c37-43c0-96b7-bac682115e6f" />

<img width="930" height="275" alt="image" src="https://github.com/user-attachments/assets/4aefc762-e3e9-4351-9c7d-21e93ea71b50" />


## 4 · 🔎 What decided each result

| Test | Line in the log |
|---|---|
| gpio_mgmt | `Monitor: Test Mgmt GPIO (GL) Passed` |
| hkspi, hkspi_power | `Monitor: Test HK SPI (GL) Passed` |
| pass_thru_fix | `Monitor: Test HK SPI Pass-thru fix (GL) Passed` |
| user_pass_thru | `Monitor: Test HK SPI Pass-thru (GL) Passed` |
| pullupdown | `Monitor: Test Pullupdown (GL) Passed` |
| sram_exec | `Monitor: Test SRAM exec (GL) Passed` |
| mem | four `Monitor: Test MEM (GL) ... passed` lines |
| uart | `UART Test (GL) passed` |
| spi_master | no mismatch message, all SPI values checked, ran to the end |
| pll | `Monitor: Test PLL Failed` (same as RTL) |
| sysctrl | `Monitor: Timeout, Test Sysctrl (RTL) Failed` (same as RTL) |

**📸 SS 4.2 — the four fixed tests passing**

<img width="1090" height="172" alt="image" src="https://github.com/user-attachments/assets/ddfd5bc5-0af8-42ca-8451-a01126894d75" />

**📸 SS 4.3 — `pll` failing in GLS**

<img width="1090" height="560" alt="image" src="https://github.com/user-attachments/assets/02cb2aa8-b6d6-4265-b671-691260999c78" />


**📸 SS 4.4 — `sysctrl` timeout in GLS**

<img width="1090" height="541" alt="image" src="https://github.com/user-attachments/assets/06883eb1-c855-4fb6-909c-a11d1af3d79c" />


## 5 · 🛠️ Testbench fix for 4 tests

`hkspi`, `hkspi_power`, `pass_thru_fix` and `user_pass_thru` stopped before the simulation with `Could not find variable i`. The testbench declared `integer i;` **after** the tasks that use it. Older `iverilog` accepted that, the newer one does not. I moved the declaration above the first `task` and saved the change as a diff:
[`hkspi`](evidence/hkspi_tb_fix.diff) · [`hkspi_power`](evidence/hkspi_power_tb_fix.diff) · [`pass_thru_fix`](evidence/pass_thru_fix_tb_fix.diff) · [`user_pass_thru`](evidence/user_pass_thru_tb_fix.diff)

This is a testbench rule, not a netlist problem.

**📸 SS 4.5 — GitHub folder with the 12 logs and 4 diff files**

<img width="1090" height="585" alt="image" src="https://github.com/user-attachments/assets/85262571-df66-4620-a336-1d4567564edd" />


## 6 · 💻 Commands used

| Command | What it does |
|---|---|
| `make clean` | removes old build files |
| `make SIM=GL GCC_PREFIX=riscv64-unknown-elf` | runs the gate-level test |
| `timeout 900 <cmd>` | stops a run after 15 minutes |
| `grep -iE "Monitor\|passed\|failed\|timeout" <log>` | finds the verdict line, ignoring case |
| `sed -i -e '/integer i;/d' -e '0,/task /s//.../'` | moves the declaration above the first task |
| `diff -u file.bak file` | saves the exact change as a diff |
| `cp tests-caravel_*.txt evidence/` | copies the logs into evidence |
| `git add . && git commit && git push origin main` | uploads the phase |

## 7 · 🗃️ Evidence and summary

[`evidence/`](evidence/): 12 logs (`tests-caravel_<test>.txt`), `caravel_gls_summary.txt`, 4 testbench `.diff` files, `run_all_gls.sh`

**✅ Checklist**
- [x] All 12 Caravel tests run with `make clean` and `make SIM=GL`
- [x] PASS or FAIL recorded for each
- [x] Compared with Week 3
- [x] Testbench issue fixed and documented

**💡 What I learned:** a test result is a line printed by the testbench, so I read the log and not the Makefile. A failure that appears in both RTL and GLS points to the test or the setup, not to the netlist.

**📝 Summary:** all 12 Caravel tests ran with the gate-level wrapper. 10 pass and 2 fail (`pll`, `sysctrl`), exactly like Week 3.
