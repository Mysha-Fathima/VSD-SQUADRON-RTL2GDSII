# Week 5 · Standalone GLS results (summary)

Full details, logs and screenshots: **[Phase 3 README](Phase3-standalone-gls/README.md)**

| Test | RTL Status (Week 3) | GLS Status |
|---|---|---|
| GPIO Mgmt | ✅ PASS | ✅ PASS |
| mem | ✅ PASS | ⏳ FILL |
| uart | ✅ PASS | ⏳ FILL |
| timer | ❌ FAIL (timeout) | ⏳ FILL |
| irq | ❌ FAIL (timeout) | ⏳ FILL |
| debug | ❌ FAIL (timeout) | ⏳ FILL |
| spi_master | ✅ PASS | ⏳ FILL |

Command per test: `make clean` and `make SIM=GL GCC_PREFIX=riscv64-unknown-elf`.

Back to [Week 5 README](README.md)
