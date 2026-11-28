# Week 5 · Makefile changes (summary)

Full explanation, snippets and screenshots: **[Phase 2 README](Phase2-makefile-modification/README.md)**

| # | Change | Why |
|---|---|---|
| 1 | Paths from a settings file ([`gls_env.sh`](Phase2-makefile-modification/evidence/gls_env.sh)) | Makefiles use `?=`, so no edit needed |
| 2 | `-march=rv32i` → `-march=rv32i_zicsr` in 20 Makefiles | GCC 13 needs the CSR extension |
| 3 | `gl/__user_project_wrapper.v` = gate-level netlist plus 8 power ports | the RTL → gate-level swap |
| 4 | New `includes.gl.caravel` (RTL list + PDK cells, no duplicates) | gate-level files of other blocks are not in my clone |
| 5 | Standalone list: `RAM128.v`, `RAM256.v` added, `DFFRAM.v` commented | missing-module errors |
| 6 | Four testbenches: `integer i;` moved above the first task | newer `iverilog` rule |

Back to [Week 5 README](README.md)
