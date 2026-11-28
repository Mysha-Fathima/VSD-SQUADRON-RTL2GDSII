# Week 5 · Standalone GLS results (summary)

Full details, logs and screenshots: **[Phase 3 README](Phase3-standalone-gls/README.md)**

| Test | RTL Status (Week 3) | GLS Status |
|---|---|---|
| GPIO Mgmt | ✅ PASS | ✅ PASS |
| mem | ✅ PASS | ⏱ Not completed (40 min limit) |
| uart | ✅ PASS | ⏱ Not completed (40 min limit) |
| timer | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| irq | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| debug | ❌ FAIL (timeout) | ⏱ No result in 15 min (RTL also times out) |
| spi_master | ✅ PASS | ⏱ Not completed (40 min limit) |

Command per test: `make clean` and `make SIM=GL GCC_PREFIX=riscv64-unknown-elf`.

Back to [Week 5 README](README.md)
