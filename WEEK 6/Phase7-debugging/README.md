<div align="center">

# 🐞 Week 6 · Phase 7 — Debugging and Insights

### What went wrong, how I found it, and what I learned

![Phase](https://img.shields.io/badge/phase-7%20of%207-blue?style=for-the-badge) ![Status](https://img.shields.io/badge/status-done-brightgreen?style=for-the-badge) ![Issues](https://img.shields.io/badge/issues%20solved-8-brightgreen?style=for-the-badge)

**Author:** Mysha Fathima · **Period:** 30 Nov – 1 Dec 2026 · **Block:** `clock_div`
· [← Phase 6](../Phase6-rtl-vs-gls/README.md) · [Week 6 home](../README.md)

</div>

---

## 📑 Contents

| # | Section |
|---|---|
| 1 | [Objective](#1--objective) |
| 2 | [Issues faced](#2--issues-faced) |
| 3 | [Debugging steps taken](#3--debugging-steps-taken) |
| 4 | [Key learnings](#4--key-learnings) |
| 5 | [Commands used](#5--commands-used) |
| 6 | [Evidence and summary](#6--evidence-and-summary) |

---

## 1 · 🎯 Objective

Document the issues I faced, the debugging steps I took and the key learnings.

## 2 · 🧩 Issues faced

| # | Problem | What I saw | Cause | Fix |
|---|---|---|---|---|
| 1 | `timer` not available | only `timer_tb.v` in `find` | the timer is inside the generated LiteX core | chose `clock_div` |
| 2 | ORFS stopped at start | `No module named 'yaml'` | `source oss-cad-suite/environment` put its own Python first, and it has no `yaml` | `export PATH=$HOME/OpenROAD-flow-scripts/.venv/bin:$PATH` then `hash -r` |
| 3 | ORFS could not find Yosys | `YOSYS_EXE is set to ... not found or not executable` | ORFS looks in its own install folder, my Yosys is in oss-cad-suite | `make ... YOSYS_EXE=$(which yosys)` |
| 4 | Yosys error on line 47 | `undefined macro CLK_DIV` | I copied only `clock_div.v`, the macro is in `defines.v` | `export VERILOG_DEFINES = -DCLK_DIV=2` in `config.mk` |
| 5 | iverilog error on line 108 | `Concatenation operand "'sd2" has indefinite width` | `-DCLK_DIV=2` has no bit width, and `{1'b0,`CLK_DIV}` needs one | use `-DCLK_DIV=3'b010` |
| 6 | My first patch did nothing | `diff` printed nothing | I guessed a wrong cause and patched a copy with `sed` | dropped it and fixed the real cause (the define) |
| 7 | RTL N = 2 gave 0 edges, GLS gave 100 | `edges=0 FAIL` in RTL only | testbench started with `resetb = 0`, so the async reset saw no falling edge | start with `resetb = 1` |
| 8 | Small laptop (4.8 GB RAM) | slow and tight on memory | long Week 5 simulations ran at the same time | `nohup nice -n 5/19` for background jobs, `free -h` checks |

**📸 SS 7.1 — `yaml` error**

<img width="1090" height="316" alt="image" src="https://github.com/user-attachments/assets/6c3ea86d-86e2-48ff-b478-238d2efa2ad2" />


**📸 SS 7.2 — `YOSYS_EXE` error**

<img width="1096" height="390" alt="image" src="https://github.com/user-attachments/assets/dd1407b4-429f-4f6d-9f1c-4dcf559f880f" />


**📸 SS 7.3 — `CLK_DIV` macro error from Yosys**

<img width="1090" height="113" alt="image" src="https://github.com/user-attachments/assets/ec7a8af7-e25d-45e0-8e89-fd0fb90066d3" />


**📸 SS 7.4 — iverilog width error**

<img width="1090" height="125" alt="image" src="https://github.com/user-attachments/assets/2a2a18fd-cdc0-4755-ae95-a649789386d5" />


**📸 SS 7.5 — RTL N = 2 FAIL**

<img width="1001" height="200" alt="image" src="https://github.com/user-attachments/assets/325eafa9-1db0-4b92-a43b-ab541bcc3338" />


## 3 · 🧭 Debugging steps taken

```mermaid
flowchart LR
    A["Error in log"] --> B["Read the FIRST error"]
    B --> C["grep -rn to find the cause"]
    C --> D["sed -n to see the exact lines"]
    D --> E["Fix in config or testbench"]
    E --> F["rm old results and re-run"]
    F --> G["diff and logs to confirm"]
```

1. Read the **first** error in the log and ignore what comes after it.
2. Find the cause with `grep -rn "name" folder` (for example where `CLK_DIV` is defined).
3. Look at the exact lines with `sed -n 'a,bp' file`.
4. Fix it in the config or testbench, never inside the original RTL.
5. Delete old results with `rm -rf results/... logs/...` before a re-run, so old files do not hide new errors.
6. Check with `diff` that a change really did something.

## 4 · 💡 Key learnings

- Two tools can read the **same** macro differently, so I should test with each tool.
- "Works in synthesis" does not mean "works in simulation".
- An asynchronous reset needs a **real edge**, and the testbench must create it.
- A gate-level netlist loses the RTL hierarchy, and the names change to `_116_` and similar.
- Background jobs with `nice` let me run long jobs on a small laptop.
- Guessing a cause without evidence wastes time. Logs and `diff` are my proof.

## 5 · 💻 Commands used

| Command | What it does |
|---|---|
| `grep -rn "word" dir` | finds where something is used or defined |
| `sed -n '44,50p' file` | prints only lines 44 to 50 |
| `diff a b` | shows what changed between two files |
| `hash -r` | makes the shell forget where commands were found before |
| `which tool` | shows which copy of a tool the shell will run |
| `free -h` | shows free memory |
| `rm -rf results/... logs/...` | clears an old run |

## 6 · 🗃️ Evidence and summary

[`evidence/`](evidence/): `orfs_final_run.log`

**✅ Checklist**
- [x] Issues listed with cause and fix
- [x] Debugging steps written
- [x] Key learnings written

---
**💡 What I learned:** most of the time went into set-up problems, not the design. Reading the first error and proving each fix made the difference.

---
**📝 Summary:** I faced 8 issues, from the Python and Yosys paths to a macro and a testbench reset. All were fixed and documented, and the block finished RTL → GDS → GLS with RTL and GLS matching.
