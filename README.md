<div align="center">

<img src="./chip-banner.svg" width="100%" alt="SEMI ARC: 100 Days of SystemVerilog">

<a href="https://github.com/shammy095/SEMIARC-100-days-of-systemverilog">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=20&duration=2800&pause=900&color=00E5FF&center=true&vCenter=true&width=720&lines=Logic+Gates+%E2%86%92+RTL+%E2%86%92+Verification+%E2%86%92+UVM;One+design.+One+testbench.+Every+day.;always_ff+%40(posedge+clk)+learn+%3C%3D+learn+%2B+1%3B" alt="Typing animation">
</a>

<br>

<img src="https://img.shields.io/badge/CHALLENGE-100%20DAYS-00E5FF?style=for-the-badge&labelColor=0A192F" alt="Challenge 100 Days">
<img src="https://img.shields.io/badge/STARTED-OCT%2020%2C%202026-1E90FF?style=for-the-badge&labelColor=0A192F" alt="Started Oct 20, 2026">
<img src="https://img.shields.io/badge/CURRENT-DAY%2060-00E5FF?style=for-the-badge&labelColor=0A192F" alt="Current Day 60">
<img src="https://img.shields.io/github/last-commit/shammy095/SEMIARC-100-days-of-systemverilog?style=for-the-badge&labelColor=0A192F&color=1E90FF&label=LAST%20PUSH" alt="Last commit">

<a href="https://github.com/shammy095"><img src="https://img.shields.io/badge/GitHub-shammy095-000000?style=for-the-badge&logo=github&logoColor=00E5FF&labelColor=0A192F" alt="GitHub shammy095"></a>
<a href="https://www.linkedin.com/in/shaik-abdul-shammy"><img src="https://img.shields.io/badge/LinkedIn-Connect-0A192F?style=for-the-badge&logo=linkedin&logoColor=00E5FF" alt="LinkedIn"></a>

<br><br>

<img src="./progress.svg" width="100%" alt="Progress: Day 60 of 100">

<br>

**[About](#about-the-challenge) · [Roadmap](#roadmap) · [Day Index](#day-index) · [Tools](#tools-and-technologies) · [Run It](#how-to-run) · [Connect](#connect-with-me)**

</div>

<br>

<a id="about-the-challenge"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=ABOUT%20THE%20CHALLENGE&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="About the Challenge">

**SEMI ARC** is a 100-day engineering journey from digital logic fundamentals to RTL design, SystemVerilog-based functional verification, and an introduction to UVM.

Every day gets its own folder with the **design**, the **testbench**, and **simulation evidence** (Vivado TCL console log and waveform). The challenge began on **October 20, 2026**.

I am an **Electronics and Communication Engineering (ECE)** student pursuing **Front-End VLSI Design and Design & Verification**. This repository is my public record of that foundation: synthesizable RTL, structured testbenches, and a steady climb toward industry verification methodology.

<div align="center">

| 🧩 Designs built | 🧪 Testbenches | 🧬 SV / OOP examples | 🎓 Certification |
|:---:|:---:|:---:|:---:|
| **33** RTL modules | **33** self-written TBs | **14** SV language examples | SystemVerilog HDV (Coursera) |

</div>

<br>

<a id="roadmap"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=ROADMAP&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Roadmap">

```mermaid
flowchart LR
    P1["⚡ Combinational<br/>Day 12–16"] --> P2["🔁 Latches & FFs<br/>Day 17–24"]
    P2 --> P3["🔢 Counters & Registers<br/>Day 25–33"]
    P3 --> P4["🧠 FSMs<br/>Day 34–38"]
    P4 --> P5["💾 Memories & Utility<br/>Day 39–45"]
    P5 --> P6["🧬 SV Data Types<br/>Day 46–52"]
    P6 --> P7["🔌 TB Constructs<br/>Day 53–56"]
    P7 --> P8["🧱 OOP<br/>Day 57–60"]
    P8 --> P9["🚀 Randomization · Coverage · UVM<br/>Day 61–100"]

    classDef done fill:#0A192F,stroke:#00E5FF,stroke-width:2px,color:#FFFFFF;
    classDef next fill:#000000,stroke:#1E90FF,stroke-width:2px,stroke-dasharray:6 4,color:#9FB3C8;
    class P1,P2,P3,P4,P5,P6,P7,P8 done;
    class P9 next;
```

<br>

<a id="day-index"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=DAY%20INDEX&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Day Index">

> Click a day number to open its folder. Days 1–11 and Day 23 are not yet uploaded to this repository.

### ⚡ Phase 1 · Combinational Logic

| Day | Topic | Key Concepts | Design | Testbench |
|:---:|---|---|---|---|
| [**12**](./12/) | 4-bit Even Parity Generator | XOR reduction, parity | [`evenparity_generator_4bit.sv`](./12/evenparity_generator_4bit.sv) | [`tb`](./12/evenparity_generator_4bit_tb.sv) |
| [**13**](./13/) | 8-bit Even Parity Generator | Reduction operator `^`, scaling width | [`evenparity_generator_8bit.sv`](./13/evenparity_generator_8bit.sv) | [`tb`](./13/evenparity_generator_tb.sv) |
| [**14**](./14/) | BCD to 7-Segment Decoder | `case` decoding, display encoding | [`seven_segment_decoder.sv`](./14/seven_segment_decoder.sv) | [`tb`](./14/seven_segment_decoder_tb.sv) |
| [**15**](./15/) | Binary to Gray Code Converter | Code conversion, `b ^ (b >> 1)` | [`binary_to_gray.sv`](./15/binary_to_gray.sv) | [`tb`](./15/binary_to_gray_tb.sv) |
| [**16**](./16/) | Gray to Binary Code Converter | Cascaded XOR | [`gray_binary.sv`](./16/gray_binary.sv) | [`tb`](./16/gray_binary_tb.sv) |

### 🔁 Phase 2 · Latches and Flip-Flops

| Day | Topic | Key Concepts | Design | Testbench |
|:---:|---|---|---|---|
| [**17**](./17/) | SR Latch (NOR) | Level-sensitive storage, invalid state | [`sr_latch.sv`](./17/sr_latch.sv) | [`tb`](./17/sr_latch_tb.sv) |
| [**18**](./18/) | SR Latch (NAND) | Active-low inputs | [`sr_latch_nand.sv`](./18/sr_latch_nand.sv) | [`tb`](./18/sr_latch_nand_tb.sv) |
| [**19**](./19/) | D Latch | Transparent latch, enable | [`d_latch.sv`](./19/d_latch.sv) | [`tb`](./19/d_latch_tb.sv) |
| [**20**](./20/) | D Latch using NAND Gates | Gate-level modelling | [`d_latch_nand.sv`](./20/d_latch_nand.sv) | [`tb`](./20/d_latch_nand_tb.sv) |
| [**21**](./21/) | JK Flip-Flop | Edge triggering, toggle mode | [`jk_flipflop.sv`](./21/jk_flipflop.sv) | [`tb`](./21/jk_flipflop_tb.sv) |
| [**22**](./22/) | T Flip-Flop | Toggle storage, `always_ff` | [`T_flipflop.sv`](./22/T_flipflop.sv) | [`tb`](./22/T_flipflop_tb.sv) |
| [**24**](./24/) | D Flip-Flop with Synchronous Reset | Sync vs async reset | [`d_flipflop_synch.sv`](./24/d_flipflop_synch.sv) | [`tb`](./24/d_flipflop_synch_tb.sv) |

### 🔢 Phase 3 · Counters and Shift Registers

| Day | Topic | Key Concepts | Design | Testbench |
|:---:|---|---|---|---|
| [**25**](./25/) | 4-bit Up Counter | Synchronous counting | [`upcounter_4bit.sv`](./25/upcounter_4bit.sv) | [`tb`](./25/upcounter_4bit_tb.sv) |
| [**26**](./26/) | 4-bit Up/Down Counter | Direction control | [`up_down_counter.sv`](./26/up_down_counter.sv) | [`tb`](./26/waveform.sv) |
| [**27**](./27/) | Modulo-N Counter | Parameterised terminal count | [`counter_modulo_n.sv`](./27/counter_modulo_n.sv) | [`tb`](./27/counter_modulo_n_tb.sv) |
| [**28**](./28/) | SISO Shift Register | Serial in, serial out | [`siso.sv`](./28/siso.sv) | [`tb`](./28/siso_tb.sv) |
| [**29**](./29/) | SIPO Shift Register | Serial to parallel | [`sipo.sv`](./29/sipo.sv) | [`tb`](./29/sipo_tb.sv) |
| [**30**](./30/) | PISO Shift Register | Parallel load, serial shift | [`piso.sv`](./30/piso.sv) | [`tb`](./30/piso_tb.sv) |
| [**31**](./31/) | PIPO Register | Parallel load and output | [`pipo.sv`](./31/pipo.sv) | [`tb`](./31/pipo_tb.sv) |
| [**32**](./32/) | Ring Counter | One-hot rotation | [`ring_counter.sv`](./32/ring_counter.sv) | [`tb`](./32/ring_counter_tb.sv) |
| [**33**](./33/) | Johnson Counter | Twisted-ring, 2N states | [`johnson_counter.sv`](./33/johnson_counter.sv) | [`tb`](./33/johnson_counter_tb.sv) |

### 🧠 Phase 4 · Finite State Machines

| Day | Topic | Key Concepts | Design | Testbench |
|:---:|---|---|---|---|
| [**34**](./34/) | Moore FSM: `1011` Sequence Detector | Output from state, overlapping detection | [`moore_fsm1011.sv`](./34/moore_fsm1011.sv) | [`tb`](./34/moore_fsm1011_tb.sv) |
| [**35**](./35/) | Mealy FSM: `1011` Sequence Detector | Output from state and input | [`mealy_1011.sv`](./35/mealy_1011.sv) | [`tb`](./35/mealy_1011_tb.sv) |
| [**36**](./36/) | Traffic Light Controller | Timed state transitions | [`traffic_light.sv`](./36/traffic_light.sv) | [`tb`](./36/traffic_light_tb.sv) |
| [**37**](./37/) | Two-Coin Vending Machine | FSM with change and dispense | [`twocoin_vendingmachine.sv`](./37/twocoin_vendingmachine.sv) | [`tb`](./37/twocoin_vendingmachine_tb.sv) |
| [**38**](./38/) | Sequence Generator `10110011` | FSM-driven pattern output | [`sequence_genrator_10110011.sv`](./38/sequence_genrator_10110011.sv) | [`tb`](./38/sequence_genrator_10110011_tb.sv) |

### 💾 Phase 5 · Memories and Utility Blocks

| Day | Topic | Key Concepts | Design | Testbench |
|:---:|---|---|---|---|
| [**39**](./39/) | Synchronous FIFO | Read/write pointers, full and empty flags | [`synchronous_fifo.sv`](./39/synchronous_fifo.sv) | [`tb`](./39/synchronous_fifo_tb.sv) |
| [**40**](./40/) | Single-Port RAM | Memory arrays, read/write enable | [`single_port_RAM.sv`](./40/single_port_RAM.sv) | [`tb`](./40/single_port_RAM_tb.sv) |
| [**41**](./41/) | Dual-Port RAM | Independent ports, simultaneous access | [`dual_port_RAM.sv`](./41/dual_port_RAM.sv) | [`tb`](./41/dual_port_RAM_tb.sv) |
| [**42**](./42/) | ROM | `$readmemh` initialisation from `data.hex` | [`ROM.sv`](./42/ROM.sv) | [`tb`](./42/ROM_tb.sv) |
| [**43**](./43/) | Rising Edge Detector | Registered previous value | [`rising_edge_detector.sv`](./43/rising_edge_detector.sv) | [`tb`](./43/rising_edge_detector_tb.sv) |
| [**44**](./44/) | Switch Debounce Circuit | Stable-count filtering | [`debounce_circuit.sv`](./44/debounce_circuit.sv) | [`tb`](./44/debounce_circuit_tb.sv) |
| [**45**](./45/) | FSM-Based Up/Down/Load Counter | `typedef enum` states in RTL | [`fsm_counter.sv`](./45/fsm_counter.sv) | [`tb`](./45/fsm_counter_tb.sv) |

### 🧬 Phase 6 · SystemVerilog Data Types

| Day | Topic | Key Concepts | Source |
|:---:|---|---|---|
| [**46**](./46/) | `typedef enum` | Named states, enum methods | [`typedef_enum_example.sv`](./46/typedef_enum_example.sv) |
| [**47**](./47/) | `struct` | Grouping related fields | [`struct_student_details.sv`](./47/struct_student_details.sv) |
| [**48**](./48/) | `union` | Shared storage | [`union_student.sv`](./48/union_student.sv) |
| [**49**](./49/) | `parameter` vs `localparam` | Overridable vs fixed constants | [`parameter_localparameter.sv`](./49/parameter_localparameter.sv) |
| [**50**](./50/) | 🎓 **Milestone:** Coursera certificate | *SystemVerilog Tutorials: Hardware Design & Verification* (Starweaver) | [`certificate`](./50/SYSTEM_VERILOG_COURSERA.pdf) |
| [**51**](./51/) | Associative Arrays | Sparse storage, `exists` / `first` / `next` | [`assosiative_arrays.sv`](./51/assosiative_arrays.sv) |
| [**52**](./52/) | Queues | `push_back`, `pop_front`, dynamic size | [`QUEUES.sv`](./52/QUEUES.sv) |

### 🔌 Phase 7 · Testbench Constructs

| Day | Topic | Key Concepts | Source |
|:---:|---|---|---|
| [**53**](./53/) | Static vs Automatic Tasks | Variable lifetime, re-entrancy | [`static_task_example.sv`](./53/static_task_example.sv) |
| [**54**](./54/) | Interfaces and Modports | Master/slave bus interface | [`interface_concept.sv`](./54/interface_concept.sv) |
| [**55**](./55/) | Clocking Blocks | Synchronous sampling and driving | [`clocking_blocks.sv`](./55/clocking_blocks.sv) |
| [**56**](./56/) | Interface + Clocking Block + Modports | 4-bit comparator verified through an interface | [`interface_example3`](./56/interface_example3.vhd.bak) |

### 🧱 Phase 8 · Object-Oriented Programming

| Day | Topic | Key Concepts | Source |
|:---:|---|---|---|
| [**57**](./57/) | Classes and Objects | Constructor `new()`, `this`, handle assignment | [`oops_example1`](./57/oops_example1.sv.bak) |
| [**58**](./58/) | Shallow Copy | `new s1` vs handle copy | [`oops_shallowcopy`](./58/oops_shallowcopy.sv.bak) |
| [**59**](./59/) | Shallow Copy Limitation | Nested object handles stay shared | [`oops_shallowcopy2.sv`](./59/oops_shallowcopy2.sv) |
| [**60**](./60/) | Deep Copy | Custom `copy()` method for nested classes | [`oops_deep_copy`](./60/oops_deep_copy.sv.bak) |

### 🚀 Coming Up · Day 61–100

Inheritance and polymorphism, randomization and constraints, mailboxes and semaphores, layered testbenches, assertions (SVA), functional coverage, and UVM fundamentals.

<br>

<a id="tools-and-technologies"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=TOOLS%20AND%20TECHNOLOGIES&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Tools and Technologies">

<div align="center">

<img src="https://img.shields.io/badge/Verilog%20HDL-0A192F?style=for-the-badge&color=1E90FF" alt="Verilog HDL">
<img src="https://img.shields.io/badge/SystemVerilog-0A192F?style=for-the-badge&color=00E5FF" alt="SystemVerilog">
<img src="https://img.shields.io/badge/Xilinx%20Vivado-0A192F?style=for-the-badge&color=1E90FF" alt="Xilinx Vivado">
<img src="https://img.shields.io/badge/Git-0A192F?style=for-the-badge&logo=git&logoColor=00E5FF&color=1E90FF" alt="Git">
<img src="https://img.shields.io/badge/GitHub-0A192F?style=for-the-badge&logo=github&logoColor=00E5FF&color=00E5FF" alt="GitHub">

</div>

<br>

<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=OBJECTIVES&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Objectives">

- [x] Build a strong foundation in digital design, from logic gates to sequential systems.
- [x] Write clean, synthesizable RTL in Verilog and SystemVerilog.
- [x] Develop a testbench for every design and validate it through simulation.
- [x] Learn SystemVerilog data types, interfaces, clocking blocks, and OOP.
- [ ] Progress from directed testing toward constrained-random, coverage-driven verification.
- [ ] Gain working familiarity with UVM fundamentals.
- [ ] Maintain a consistent daily habit with a transparent public record, all 100 days.

<br>

<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=REPOSITORY%20STRUCTURE&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Repository Structure">

```text
SEMIARC-100-days-of-systemverilog/
├── README.md
├── chip-banner.svg          # animated header
├── progress.svg             # animated progress bar
├── 12/ … 22/                # Combinational logic, latches, flip-flops
├── 24/ … 33/                # Counters and shift registers
├── 34/ … 45/                # FSMs, memories, utility blocks
├── 46/ … 52/                # SystemVerilog data types
├── 53/ … 56/                # Tasks, interfaces, clocking blocks
└── 57/ … 60/                # Object-oriented programming
    ├── <design>.sv          # RTL / example source
    ├── <design>_tb.sv       # testbench
    ├── tcl.txt              # Vivado TCL console output
    └── waveform.png         # simulation waveform
```

<br>

<a id="how-to-run"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=HOW%20TO%20RUN&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="How to Run">

```bash
git clone https://github.com/shammy095/SEMIARC-100-days-of-systemverilog.git
cd SEMIARC-100-days-of-systemverilog/39   # pick any day
```

1. Open Xilinx Vivado and create an RTL project.
2. Add the day's design file as a **design source** and the `_tb.sv` file as a **simulation source**.
3. Set the testbench as the simulation top.
4. Run **Behavioral Simulation** and compare with the `waveform.png` and `tcl.txt` in the folder.

<br>

<a id="connect-with-me"></a>
<img src="https://capsule-render.vercel.app/api?type=rect&height=55&color=0:000000,100:0A192F&text=CONNECT%20WITH%20ME&fontColor=00E5FF&fontSize=22&fontAlign=50&fontAlignY=55&animation=fadeIn" width="100%" alt="Connect With Me">

<div align="center">

<a href="https://github.com/shammy095"><img src="https://img.shields.io/badge/GitHub-shammy095-000000?style=for-the-badge&logo=github&logoColor=00E5FF&labelColor=0A192F" alt="GitHub shammy095"></a>
<a href="https://www.linkedin.com/in/shaik-abdul-shammy"><img src="https://img.shields.io/badge/LinkedIn-Shaik%20Abdul%20Shammy-0A192F?style=for-the-badge&logo=linkedin&logoColor=00E5FF" alt="LinkedIn Shaik Abdul Shammy"></a>

<br><br>

⭐ **If this repository helps you learn, consider giving it a star.** ⭐

<br>

<img src="https://capsule-render.vercel.app/api?type=waving&section=footer&height=140&color=0:00B8D4,55:0A192F,100:000000&text=LEARN.%20BUILD.%20VERIFY.%20REPEAT.&fontColor=00E5FF&fontSize=26&fontAlignY=62&animation=twinkling" width="100%" alt="LEARN. BUILD. VERIFY. REPEAT.">

</div>
