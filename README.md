# 🚀 VSD Squadron RTL-to-GDSII Program

<p align="center">
  <img src="https://img.shields.io/badge/Program-VSD%20Squadron-blue?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Domain-VLSI%20Physical%20Design-purple?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Focus-RTL--to--GDSII-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Progress-All%206%20Weeks%20Completed-brightgreen?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Board%20Boot-Flashed%20and%20Verified-brightgreen?style=for-the-badge" />
</p>

<p align="center">
  <b>Physical Design Fundamentals • Open-Source EDA • RTL Workflows • Verification • Gate-Level Simulation</b>
</p>

---

<p align="center">
   <b><img width="566" height="365" alt="image" src="https://github.com/user-attachments/assets/8adeb88e-3d9e-450b-8afd-12119ef6a285" /></b>
</p>

## 📌 About This Repository

Welcome to my **VSD Squadron RTL-to-GDSII Program** repository.

This repository documents my hands-on learning journey in VLSI Physical Design over **six weeks**: OpenLane fundamentals, ORFS toolchain setup, block-level verification, RTL-to-GDSII of a real SoC wrapper, gate-level simulation, and finally an independent block taken from **RTL → GDS → GLS**.

The work is organised week-wise and phase-wise, with diagrams, evidence files, logs, commands and screenshots, so each activity can be reviewed on its own.

---

## 🎯 Program Objectives

- Understand the RTL-to-GDSII implementation flow.
- Build foundations in ASIC Physical Design.
- Use OpenLane, OpenROAD and ORFS in a real workflow.
- Run standalone and Caravel-based verification.
- Validate implemented designs with gate-level simulation.
- Debug real tool and design issues.
- Develop Linux, Git and documentation skills.

---

## 📅 Weekly Progress Tracker

| Week | Topic | Key Areas | Status |
|---|---|---|---|
| Week 1 | OpenLane Physical Design Workshop | Physical Design fundamentals, SKY130, RTL2GDS, PNR | ✅ Completed |
| Week 2 | Toolchain Mastery and ORFS — Cloud to Local | Cloud ORFS, toolchain setup, local installation, RTL2GDS run, Unix debugging | ✅ Completed |
| Week 3 | Block-Level Verification | Standalone and Caravel verification flow | ✅ Completed |
| Week 4 | RTL-to-GDS of the User Project Wrapper | ORFS for a real wrapper, 100 MHz, full flow, outputs | ✅ Completed |
| Week 5 | Gate-Level Simulation (GLS) | Netlist integration, Makefile changes, standalone and Caravel GLS, GTKWave, RTL vs GLS | ✅ Completed |
| Week 6 | Independent Block: RTL → GDS → GLS | `clock_div` through ORFS, GLS, waveforms, debugging | ✅ Completed |

---

## 🏁 Results at a Glance

| Week | Key result |
|---|---|
| Week 3 | Standalone: 4 PASS, 3 timeouts · Caravel: 10 PASS, 2 FAIL |
| Week 4 | `user_project_wrapper` RTL → GDS at 100 MHz, final netlist `6_final.v` |
| Week 5 | Caravel GLS 10 PASS + 2 FAIL, **12/12 match RTL** · Standalone GLS 4 PASS (`timer`, `irq`, `debug` time out in RTL too) |
| Week 6 | `clock_div`: timing met at 100 MHz (WNS 0.00), 134 cells, 0 antenna violations, GDSII generated, **RTL and GLS match** (3/3 PASS) |

---

## 🗺️ Repository Map

| Week | Folder | What is inside |
|---|---|---|
| 1 | [WEEK 1-openlane-workshop](<WEEK 1-openlane-workshop/README.md>) | OpenLane workshop |
| 2 | [WEEK 2](<WEEK 2/README.md>) | Cloud and local ORFS, Unix debugging |
| 3 | [WEEK 3](<WEEK 3/README.md>) | Standalone and Caravel verification |
| 4 | [WEEK 4](<WEEK 4/README.md>) | Wrapper RTL-to-GDS |
| 5 | [WEEK 5](<WEEK 5/README.md>) | Gate-level simulation |
| 6 | [WEEK 6](<WEEK 6/README.md>) | Independent block, `clock_div` |

---

## 📚 Weekly Documentation

<details>
<summary><b>📘 Week 1 — OpenLane Physical Design Workshop</b></summary>

**Focus:** Physical Design fundamentals and the OpenLane workflow.

[➡️ View Week 1 README](<WEEK 1-openlane-workshop/README.md>)

</details>

<details>
<summary><b>📘 Week 2 — Toolchain Mastery and ORFS</b></summary>

**Focus:** ORFS execution, toolchain understanding, local setup, RTL-to-GDSII run, and Unix debugging.

[➡️ View Week 2 README](<WEEK 2/README.md>)

| Phase | Topic | Status |
|---|---|---|
| Phase 1 | Cloud ORFS | ✅ Completed |
| Phase 2 | Toolchain Understanding | ✅ Completed |
| Phase 3 | Local Installation | ✅ Completed |
| Phase 4 | Local RTL-to-GDSII Run | ✅ Completed |
| Phase 5 | Unix Debugging | ✅ Completed |

</details>

<details>
<summary><b>📘 Week 3 — Block-Level Verification</b></summary>

**Focus:** Standalone verification, standalone tests, Caravel tests, verification flow, and documentation.

[➡️ View Week 3 README](<WEEK 3/README.md>)

| Phase | Topic | Status |
|---|---|---|
| Phase 1 | Standalone Verification | ✅ Completed |
| Phase 2 | Standalone Tests | ✅ Completed |
| Phase 3 | Caravel Tests | ✅ Completed |
| Phase 4 | Verification Flow | ✅ Completed |
| Phase 5 | Documentation | ✅ Completed |

</details>

<details>
<summary><b>📘 Week 4 — RTL-to-GDS of the User Project Wrapper</b></summary>

**Focus:** Running a real top-level wrapper through ORFS at 100 MHz, from RTL to GDSII, and documenting every stage.

[➡️ View Week 4 README](<WEEK 4/README.md>)

| Phase | Topic | Link | Status |
|---|---|---|---|
| Phase 1 | Analyze the wrapper | [Phase 1](<WEEK 4/Phase1-analyze-wrapper/README.md>) | ✅ Completed |
| Phase 2 | ORFS design environment | [Phase 2](<WEEK 4/Phase2-orfs-setup/README.md>) | ✅ Completed |
| Phase 3 | 100 MHz clock constraint | [Phase 3](<WEEK 4/Phase3-clock-constraint/README.md>) | ✅ Completed |
| Phase 4 | RTL-to-GDS flow | [Phase 4](<WEEK 4/Phase4-rtl2gds-run/README.md>) | ✅ Completed |
| Phase 5 | Outputs for gate-level work | [Phase 5](<WEEK 4/Phase5-gate-level-outputs/README.md>) | ✅ Completed |
| Phase 6 | Debugging | [Phase 6](<WEEK 4/Phase6-debugging/README.md>) | ✅ Completed |

</details>

<details>
<summary><b>📘 Week 5 — Gate-Level Simulation (GLS)</b></summary>

**Focus:** Putting the Week 4 gate-level netlist of `user_project_wrapper` into the Week 3 tests (hybrid GLS) and checking that the chip behaves like the RTL.

[➡️ View Week 5 README](<WEEK 5/README.md>) · [Makefile changes](<WEEK 5/makefile_changes.md>) · [Standalone results](<WEEK 5/standalone_gls_results.md>) · [Caravel results](<WEEK 5/caravel_gls_results.md>)

| Phase | Topic | Link | Status |
|---|---|---|---|
| Phase 1 | Prepare the gate-level netlist | [Phase 1](<WEEK 5/Phase1-netlist-integration/README.md>) | ✅ Completed |
| Phase 2 | Modify the verification flow | [Phase 2](<WEEK 5/Phase2-makefile-modification/README.md>) | ✅ Completed |
| Phase 3 | Standalone GLS (7 tests) | [Phase 3](<WEEK 5/Phase3-standalone-gls/README.md>) | ✅ Completed |
| Phase 4 | Caravel GLS (12 tests) | [Phase 4](<WEEK 5/Phase4-caravel-gls/README.md>) | ✅ Completed |
| Phase 5 | GTKWave visualization | [Phase 5](<WEEK 5/Phase5-gtkwave/README.md>) | ✅ Completed |
| Phase 6 | RTL vs GLS comparison | [Phase 6](<WEEK 5/Phase6-rtl-vs-gls/README.md>) | ✅ Completed |
| Phase 7 | Debugging | [Phase 7](<WEEK 5/Phase7-debugging/README.md>) | ✅ Completed |

</details>

<details>
<summary><b>📘 Week 6 — Independent Block: RTL → GDS → GLS</b></summary>

**Focus:** I chose one block myself, **`clock_div`** (a programmable clock divider), and took it from RTL to GDSII with OpenROAD at 100 MHz, then validated the final netlist with gate-level simulation and GTKWave.

[➡️ View Week 6 README](<WEEK 6/README.md>)

| Phase | Topic | Link | Status |
|---|---|---|---|
| Phase 1 | Block selection and analysis | [Phase 1](<WEEK 6/Phase1-block-selection/README.md>) | ✅ Completed |
| Phase 2 | RTL-to-GDS implementation | [Phase 2](<WEEK 6/Phase2-rtl2gds-implementation/README.md>) | ✅ Completed |
| Phase 3 | Implementation outputs | [Phase 3](<WEEK 6/Phase3-implementation-outputs/README.md>) | ✅ Completed |
| Phase 4 | Gate-level simulation | [Phase 4](<WEEK 6/Phase4-gls/README.md>) | ✅ Completed |
| Phase 5 | Waveform validation | [Phase 5](<WEEK 6/Phase5-waveforms/README.md>) | ✅ Completed |
| Phase 6 | RTL vs GLS validation | [Phase 6](<WEEK 6/Phase6-rtl-vs-gls/README.md>) | ✅ Completed |
| Phase 7 | Debugging and insights | [Phase 7](<WEEK 6/Phase7-debugging/README.md>) | ✅ Completed |

</details>

<details>
<summary><b>🔌 Board Boot — VSDSquadron (VSD0255)</b></summary>

**Focus:** I powered up the real VSDSquadron board, followed Sir's video, compiled `blink_led` for my part number `VSD0255`, and flashed it to the board over USB from WSL. The flash script wrote 2552 bytes, the read-back compare passed for every address, and four blue LEDs were lit on the board.

[🔌 View Board Boot README](BOARD-BOOT/README.md)

</details>

---

## 🔄 RTL-to-GDSII Implementation Flow

```mermaid
flowchart TD
    A["📝 RTL Design"] --> B["🔍 Functional Verification"]
    B --> C["⚙️ Logic Synthesis"]
    C --> D["📐 Floorplanning"]
    D --> E["🔌 Power Planning"]
    E --> F["📍 Placement"]
    F --> G["⏱️ Clock Tree Synthesis"]
    G --> H["🛣️ Routing"]
    H --> I["🔎 Physical Verification"]
    I --> J["📦 GDSII Generation"]
    J --> K["🧪 Gate-Level Simulation"]
```

| Stage | Description |
|---|---|
| RTL Design | Describe digital hardware functionality |
| Functional Verification | Check design behavior |
| Logic Synthesis | Convert RTL into a gate-level netlist |
| Floorplanning | Define core area and design arrangement |
| Power Planning | Build the power distribution network |
| Placement | Position standard cells |
| Clock Tree Synthesis | Build the clock distribution network |
| Routing | Connect design components |
| Physical Verification | Check layout correctness |
| GDSII Generation | Produce the physical layout database |
| Gate-Level Simulation | Check that the final netlist behaves like the RTL |

---

## 🛠️ Tools & Technologies

| Category | Tools / Technologies |
|---|---|
| Physical Design | OpenLane, OpenROAD |
| RTL-to-GDSII Flow | ORFS (OpenROAD-flow-scripts) |
| Synthesis | Yosys |
| Process Design Kit | SKY130 |
| Simulation | Icarus Verilog (`iverilog`, `vvp`) |
| Waveform Viewer | GTKWave |
| Layout & Verification | Magic, Netgen |
| Test Environment | Caravel, RISC-V GCC |
| Operating System | Linux (WSL2 Ubuntu) |
| Hardware Description | Verilog / RTL |
| Scripting | Tcl, Shell, Makefile |
| Version Control | Git, GitHub |
| Documentation | Markdown, Mermaid |

---

## 📈 Skills & Technical Exposure

| Technical Knowledge | Practical Exposure |
|---|---|
| ASIC Physical Design fundamentals | Open-source EDA workflows |
| RTL-to-GDSII concepts | Toolchain configuration and debugging |
| Floorplanning, placement, CTS, routing | Running a full flow on my own block |
| Block-level and gate-level verification | Standalone and Caravel tests, hybrid GLS |
| Waveform analysis | GTKWave, RTL vs gate-level comparison |
| Timing and constraints | 100 MHz SDC, slack reports |
| Git and GitHub | Phase-wise documentation and evidence |

---

## 📸 Documentation & Evidence

Each week has a README, and each phase has its own README and `evidence/` folder with logs, reports, netlists, waveforms and screenshots.

- 📖 Weekly and phase-wise README files
- 📊 Workflow diagrams (Mermaid)
- 📷 Screenshots and execution evidence
- 💻 Commands and scripts used
- 🐞 Debugging tables with causes and fixes

---

## 🏆 Learning Journey

```mermaid
flowchart LR
    A["Week 1<br/>OpenLane Physical Design"] --> B["Week 2<br/>ORFS Toolchain"]
    B --> C["Week 3<br/>Block-Level Verification"]
    C --> D["Week 4<br/>Wrapper RTL-to-GDS"]
    D --> E["Week 5<br/>Gate-Level Simulation"]
    E --> F["Week 6<br/>Independent Block: RTL → GDS → GLS"]
    F --> G["BOARD BOOTING"]
    G --> H["🚀 Further VLSI Learning"]
```

---

## 💡 Key Takeaways

Most of the real work was small things: file paths, a missing define, a tool that was one version too new. A passing GLS only proves the netlist matches the RTL for the test I wrote, so the testbench matters. Reading the first error in a log and then proving the fix saved me more time than guessing.

---

## 🔌 Board Boot (VSDSquadron)

My notes from running `blink_led` on the real board: [BOARD-BOOT/README.md](BOARD-BOOT/README.md)

---

## 👩‍💻 Author

<p align="center">
  <b>Mysha Fathima</b><br/>
  B.E. — Electronics & Communication Engineering<br/>
  Aspiring VLSI Physical Design Engineer
</p>

<p align="center">
  <a href="https://github.com/Mysha-Fathima">
    <img src="https://img.shields.io/badge/GitHub-Mysha--Fathima-black?style=for-the-badge&logo=github" />
  </a>
</p>

---

## 🙏 Acknowledgment

I would like to thank **VLSI System Design (VSD)** for providing the opportunity to learn and explore open-source ASIC design and VLSI Physical Design workflows through the VSD Squadron RTL-to-GDSII Program.

---

<p align="center">
  <b>🔬 Learning • Implementing • Verifying • Documenting</b><br/>
  Building a strong foundation in VLSI Physical Design.
</p>
