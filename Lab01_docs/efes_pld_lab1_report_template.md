# Electronics for Embedded Systems
## Laboratory 1 Report - FPGA Programming and Timing of an AND Gate

<!--
Drafting note, not part of the final report:
- The professor's report guide and laboratory instructions define the required experiments.
- The user's request is to turn them into a concise report, keep the setup reproducible, and leave clear places for missing measurements and photos.
- Replace every [TODO], [VERIFY], or [TO CHECK] before exporting the final PDF. The intended final length is about seven pages with the selected figures included.
-->

| Item | Information |
|---|---|
| Course | Electronics for Embedded Systems |
| Laboratory | Laboratory 1 - FPGA programming |
| Group | B02 [VERIFY] |
| Students | Eno Lamani - s374840; Tomasso - s377534; Ronald Lamani - s374836; Sani Kumar - s37xxxx [VERIFY] |
| Board | Terasic DE1-SoC |
| FPGA device | Cyclone V `5CSEMA5F31C6` |
| HDL | VHDL |
| Design entity | `project1` |
| Testbench | `testbench`, DUT instance `dut` |
| Quartus Prime version | [TODO] |
| ModelSim | Intel FPGA Starter Edition 10.5b [VERIFY] |
| Laboratory date | [TODO] |

## Abstract

This laboratory implements a two-input AND gate on the DE1-SoC FPGA. The design is checked first with an RTL simulation, then synthesized and fitted in Quartus Prime. The report compares the predicted and reported resources, studies the effect of I/O pin placement on propagation delay, and investigates the effect of progressively tighter maximum-delay constraints. The final implementation is programmed onto the board and measured with an oscilloscope. The comparison separates functional correctness from the physical delay introduced by the FPGA implementation and the external measurement setup.

## 1. Objective and project setup

The purpose of the experiment was to use the Quartus Prime flow from HDL source to programmed hardware while comparing predictions, simulation, timing analysis, and measurements. The AND gate was chosen because its complete truth table is small, but its implementation still exposes synthesis, placement, routing, timing constraints, and I/O effects.

The project was created for the DE1-SoC Cyclone V device `5CSEMA5F31C6`. The VHDL design file defined the top-level entity `project1` with inputs `a` and `b` and output `y`. The testbench was a separate entity named `testbench`; its instance of the design under test was labelled `dut`. The existing ModelSim screenshot also shows the auxiliary testbench signal `ck`. This signal is not a clock input of the AND gate and is included only as a testbench signal.

Following the workflow shown in the laboratory slides, the project was created in a writable directory, the VHDL files were added, and the project was checked with Analysis and Elaboration before full compilation. Pin assignments were made in Pin Planner, the fitted design was inspected in Chip Planner, timing was read from Timing Analyzer, and the final `.sof` file was loaded with Programmer. These steps are included only to identify the reproducible setup; the report does not list every menu click.

### 1.1 Functional description

The circuit implements

\[
y = a \land b.
\]

The output is high only when both inputs are high.

**Table 1. Expected truth table.**

| `a` | `b` | Expected `y` |
|---:|---:|---:|
| 0 | 0 | 0 |
| 0 | 1 | 0 |
| 1 | 0 | 0 |
| 1 | 1 | 1 |

The VHDL source and the stimulus used for the RTL simulation are given in the setup of Experiment 1.

## 2. Experiment 1 - Functional behavior and RTL simulation

### Prediction

The output should be low for the first three rows of Table 1 and high only for `(a,b) = (1,1)`. Because this is an RTL simulation, it should verify the Boolean relationship but should not show the physical propagation delay of the FPGA.

### Setup

We first create the entity `project1`, which describes the AND gate. It has two single-bit inputs, `a` and `b`, and one single-bit output, `y`.

```vhdl
library ieee;
use ieee.std_logic_1164.all;

entity project1 is
    port (
        a, b : in  std_logic;
        y    : out std_logic
    );
end entity project1;

architecture rtl of project1 is
begin
    -- GPIO_0[0] -> PIN_AC18
    -- GPIO_0[1] -> PIN_Y17
    y <= a and b;
end architecture rtl;
```

The two GPIO comments document the header pins used during the hardware setup. They do not assign pins by themselves; the actual pin locations are assigned later in Quartus Pin Planner.

We then create the `testbench` entity and instantiate `project1` as the design under test, using the instance name `dut`. The testbench declares signals for `a`, `b`, and `y`. The following stimulus process applies all four input combinations, keeping each combination active for 20 ns:

```vhdl
stim: process
begin
    a <= '0';
    b <= '0';
    wait for 20 ns;

    a <= '1';
    wait for 20 ns;

    a <= '0';
    b <= '1';
    wait for 20 ns;

    a <= '1';
    wait for 20 ns;

    wait;
end process stim;
```

The resulting sequence is `(a,b) = (0,0), (1,0), (0,1), (1,1)`. The output is expected to be low during the first three intervals and high during the last interval.

We configure the simulator by adding `testbench.vhd` under the simulation settings as the testbench file. We set `testbench` as the top-level module in the testbench configuration and `dut` as the design instance name. We set the simulation period to 100 ns and run **Tools -> Run Simulation Tool -> RTL Simulation**. The project top-level remains `project1`; `testbench` is the top-level only for the simulation run. The existing ModelSim capture displays `a`, `b`, `y`, and the auxiliary `ck` signal over the 100 ns window. Since `ck` is not an input of `project1`, it is not used when interpreting the AND-gate result.

### Result

The current waveform is included as Figure 1. Its visible signal names and time scale are useful evidence; the auxiliary `ck` waveform should not be interpreted as a design input.

| Test case | `a` | `b` | Observed `y` | Expected `y` | Match? |
|---|---:|---:|---:|---:|---|
| 1 | 0 | 0 | 0 | 0 | Yes |
| 2 | 1 | 0 | 0 | 0 | Yes |
| 3 | 0 | 1 | 0 | 0 | Yes |
| 4 | 1 | 1 | 1 | 1 | Yes |

![Figure 1. ModelSim RTL simulation of `project1`, showing the input signals `a` and `b` and output `y`. The `ck` signal is an auxiliary testbench signal.](<lab 1 sim.png>)

### Comparison and discussion

The waveform agrees with the truth table: `y` is high only when both inputs are high. No propagation delay is extracted from this figure. RTL simulation models the logic function before synthesis, placement, and routing; the physical delay is obtained later from Timing Analyzer and the oscilloscope.

## 3. Experiment 2 - Synthesis and resource usage

### Prediction

The AND gate is a small combinational function. It should use a minimum combinational logic resource, no registers, no embedded memory, and three user I/O pins. The exact Quartus count depends on the Cyclone V resource granularity and reporting labels.

### Setup

We first run **Processing -> Start -> Start Analysis and Elaboration**. This checks the VHDL syntax, generates the initial netlist, and makes the top-level ports available to the Pin Planner. We then run **Processing -> Start Compilation**. Quartus performs Analysis and Synthesis, fitting, assembly, timing analysis, and EDA netlist generation in one compilation.

We open the Compilation Report and inspect the Flow Summary together with the Analysis and Synthesis and Fitter reports. We record the reported logic elements/ALMs, registers, I/O pins, and memory bits. We also open **Tools -> Netlist Viewers -> RTL Viewer** and the Technology Map Viewer to confirm that the AND function is represented as combinational logic. Finally, we open **Tools -> Chip Planner**, enable the logic-element and routing layers in Layer Settings, zoom to the used logic and I/O blocks, and enable routing details. This floorplan is the source of Figure 2.

### Result

**Table 2. Expected and reported resources.**

| Resource | Expected | Reported by Quartus |
|---|---:|---:|
| Logic elements / ALMs | 1 small combinational resource or smallest equivalent | [TODO] |
| Registers | 0 | [TODO] |
| User I/O pins | 3 | [TODO] |
| Memory bits | 0 | [TODO] |

The synthesized logic was reported as [TODO: exact Quartus resource name/count]. The three top-level ports were implemented through I/O elements, while no storage or memory was needed.

![Figure 2. Chip Planner or synthesized implementation showing the relevant logic and I/O resources. Use a zoomed view with routing details enabled.](figures/fig2_synthesis_or_floorplan.png)

### Comparison and discussion

The reported resources [TODO: matched/differed from] the prediction. The important result is that the design required combinational logic but no registers or memory. If the reported logic count is larger than one conceptual AND operation, this is an architectural/reporting effect rather than evidence of additional functionality. The floorplan is included to connect the logical gate to its physical logic and I/O locations.

## 4. Experiment 3 - Pin assignment, placement, and propagation delay

### Prediction

Three unconstrained implementations were compared. Case A used no pin assignments and provided the tool-selected baseline. Case B used physically close pins and was expected to be faster than or similar to Case A. Case C used physically distant pins and was expected to be slower than Case B. The trend is not guaranteed because the fitter may move the logic and select different routes in every compilation.

### Setup

We first remove all user pin assignments in **Assignments -> Pin Planner**. For Case A, Quartus therefore selects the three I/O pins automatically. We run a full compilation, record the selected pins from the Pin Planner or the Fitter pin report, and open the Chip Planner to record the final logic location.

We then create Case B by assigning `a`, `b`, and `y` to three physically close pins that are different from the pins selected in Case A. We enter each location in the Pin Planner, check the I/O standard, and recompile the complete design because a pin change does not affect the fitted result until compilation is run again. For Case C, we replace those assignments with three pins that are physically distant, preferably on different sides of the device, and compile again.

For every case, we open **Tools -> Timing Analyzer**, create the timing netlist if necessary, and read the input-to-output paths from **Report -> Report Datasheet**. We record the `a -> y` delay, the `b -> y` delay, and the worst-case value. We also open **Tools -> Chip Planner**, enable routing details in Layer Settings, and locate the logic and connections so that the measured timing can be related to the final placement and route. No maximum-delay constraint is applied in this experiment.

### Result

**Table 3. Pin-assignment and propagation-delay results.**

| Case | `a` pin | `b` pin | `y` pin | Logic location | Predicted trend | `a -> y` | `b -> y` | Worst `t_pd` |
|---|---|---|---|---|---|---:|---:|---:|
| A: automatic | PIN_AH28 | PIN_AC25 | PIN_AH28 | LABCELL_X88_Y4_N0 | Baseline | [TODO] ns | [TODO] ns | 6.561 ns |
| B: close pins | PIN_C8 | PIN_C9 | PIN_B8 | LABCELL_X30_Y79_N30 | Lower/similar than A | [TODO] ns | [TODO] ns | 8.052 ns |
| C: distant pins | PIN_C8 | PIN_AH28 | PIN_AH8 | LABCELL_X35_Y4_N30 | Higher than A and B | [TODO] ns | [TODO] ns | 12.710 ns |

<!-- VERIFY before submission: the current table shows PIN_AH28 for both `a` and `y` in Case A. Quartus normally cannot assign two user ports to the same physical pin, so check the original Pin Planner report for this entry. -->

The worst-case delay is

\[
t_{pd,worst} = \max(t_{pd,a\rightarrow y}, t_{pd,b\rightarrow y}).
\]

![Figure 3. Chip Planner view for the automatic pin-assignment case.](figures/fig3_case_A_chip_planner.png)

![Figure 4. Chip Planner comparison of the close-pin and distant-pin cases.](figures/fig4_cases_B_C_chip_planner.png)

### Comparison and discussion

Case A is the fastest implementation, with a worst-case propagation delay of 6.561 ns. Case B has a delay of 8.052 ns, which is about 1.5 ns slower than Case A. Case C is the slowest implementation, with a delay of 12.710 ns. Therefore, the result confirms the prediction for the distant-pin case, but not for the close-pin case: the manually selected close pins in Case B do not produce a lower delay than the automatically selected pins in Case A.

The final logic locations are `LABCELL_X88_Y4_N0` for Case A, `LABCELL_X30_Y79_N30` for Case B, and `LABCELL_X35_Y4_N30` for Case C. These locations are different because Quartus chooses the internal logic placement and routing during fitting. Close I/O pins do not force the AND logic to be placed close to them. This explains why Case B can be slower than Case A. The distant pins in Case C require a longer or less favorable connection, which results in the largest delay.

## 5. Experiment 4 - Timing constraints and slack

### Prediction

One fixed pin assignment was retained and manual logic placement was removed. The maximum-delay constraint was reduced step by step. A constraint is a requirement, not a delay inserted into the circuit, so the achieved delay should remain below the requirement while timing is met. When the requirement becomes too tight, the slack should become negative.

For a maximum-delay constraint,

\[
\text{slack} = \text{required maximum delay} - \text{achieved delay}.
\]

### Setup

We choose one fixed pin assignment, for example the close-pin assignment from Case B, and record `a = [TODO]`, `b = [TODO]`, and `y = [TODO]`. We remove any manual logic-location assignment in the Assignment Editor or Chip Planner so that Quartus can choose the internal placement. Because the AND gate is combinational, we do not create a clock constraint.

We open **Tools -> Timing Analyzer**, create the timing netlist, and create or open the project's SDC file. We use **Set Maximum Delay** to specify a requirement from each input port to the output port. We begin with a loose value of approximately 20 ns, then reduce the value in several compilations. After each change, we write the SDC constraint, run a complete compilation, and wait for the fitter and timing analysis to finish.

For every constraint value, we open the Timing Analyzer Report Datasheet and the Timing Analyzer section of the Quartus Compilation Report. We record the achieved worst-case delay and slack for the Slow Model and, when available, the Fast Model. We compare the Chip Planner placement and routing between compilations. If a requirement is not met, we also inspect the Timing Closure Recommendations and record which timing model reports the violation.

### Result

**Table 4. Timing-constraint sweep.**

| Maximum-delay constraint | Achieved `t_pd` | Slow-model slack | Fast-model slack | Met? | Placement/routing changed? |
|---:|---:|---:|---:|---|---|
| [TODO] ns | [TODO] ns | [TODO] ns | [TODO] ns | [TODO] | [TODO] |
| [TODO] ns | [TODO] ns | [TODO] ns | [TODO] ns | [TODO] | [TODO] |
| [TODO] ns | [TODO] ns | [TODO] ns | [TODO] ns | [TODO] | [TODO] |
| [TODO] ns | [TODO] ns | [TODO] ns | [TODO] ns | [TODO] | [TODO] |

The first failed requirement occurred at approximately [TODO] ns. The failing model was [TODO] and the slack was [TODO] ns.

![Figure 5. Timing Analyzer report for the tightest or first failing maximum-delay constraint.](figures/fig5_timing_constraint_failure.png)

### Comparison and discussion

The fitter [changed/maintained] the logic location and [changed/maintained] the routing as the constraint became tighter. The tightest satisfied requirement was [TODO] ns. Below that value, the achieved delay could not be reduced enough, producing negative slack. This confirms that a 10 ns constraint, for example, does not make the circuit exactly 10 ns slow; it specifies the maximum acceptable delay.

## 6. Experiment 5 - Board verification and oscilloscope measurement

### Prediction

We expect the programmed board to reproduce the AND truth table. When one input is connected to a switch and kept at logic 1, the output should follow the square wave applied to the other input. When the switch is set to logic 0, the output should remain low even when the square wave changes.

For the delay measurement, we expect the oscilloscope delay to be close to the Timing Analyzer value for the same pin assignment, but not exactly equal. The oscilloscope also includes the FPGA I/O buffers, package and board connections, header contacts, probes, generator, and measurement uncertainty.

### Setup

We assign the two inputs to the board switches and the output to an LED: `a = SW0 / PIN_AB12`, `b = SW1 / PIN_AC12`, and `y = LEDR0 / PIN_V16`. After checking the I/O standards and compiling the design, we program the generated `.sof` file on the DE1-SoC and verify the four switch combinations shown in Table 5.

For the delay measurement, we reassign one input to a switch, the other input to `GPIO_0[0] / PIN_AC18` [TO CHECK], and the output to `GPIO_0[1] / PIN_Y17` [TO CHECK]. We recompile and program the design, check the Function Generator levels before connecting it to the FPGA, and keep them within the board's 3.3 V I/O range. The generator, board, and oscilloscope share a common ground. With the switch at logic 1, Channel 1 displays the generator input and Channel 2 displays the FPGA output; setting the switch to logic 0 then checks that the output remains low.

### Result

The switch/LED test results and oscilloscope values are recorded below. The entries marked `[TO CHECK]` must be replaced after the hardware measurement.

**Table 5. Hardware truth-table verification.**

| `a` | `b` | Expected output | Observed output | Match? |
|---:|---:|---:|---:|---|
| 0 | 0 | 0 | [TO CHECK] | [TO CHECK] |
| 0 | 1 | 0 | [TO CHECK] | [TO CHECK] |
| 1 | 0 | 0 | [TO CHECK] | [TO CHECK] |
| 1 | 1 | 1 | [TO CHECK] | [TO CHECK] |

If the LED is active-low, we state this in the report and distinguish the visible LED state from the logical value of `y`.

We set the Function Generator to a 100 kHz square wave as required by the laboratory instructions. The following values describe the intended setup; the exact values shown on the instruments are recorded after the measurement.

**Table 6. Function-generator and oscilloscope settings.**

| Quantity | Value |
|---|---|
| Generator waveform | Square wave [TO CHECK] |
| Generator frequency | 100 kHz target [TO CHECK] |
| Generator low/high levels | 0 V / 3.3 V target [TO CHECK] |
| Generator amplitude and offset | [TO CHECK] V |
| FPGA input header pin | `GPIO_0[0] / PIN_AC18` [TO CHECK] |
| FPGA output header pin | `GPIO_0[1] / PIN_Y17` [TO CHECK] |
| Common ground | Header ground shared by generator, board, and oscilloscope [TO CHECK] |
| Oscilloscope Channel 1 | FPGA input signal |
| Oscilloscope Channel 2 | FPGA output signal |
| Overview horizontal scale | About 2 us/div target [TO CHECK] |
| Edge-measurement horizontal scale | A ns/div setting that separates the two 50% crossings [TO CHECK] |
| Channel 1 vertical scale | About 1 V/div target [TO CHECK] |
| Channel 2 vertical scale | About 1 V/div target [TO CHECK] |
| Measured frequency | [TO CHECK] Hz |
| Rising-edge delay, 50% crossings | [TO CHECK] ns |
| Falling-edge delay, 50% crossings | [TO CHECK] ns |

![Figure 6. Oscilloscope screenshot or photograph showing the input on Channel 1 and FPGA output on Channel 2. Add the time/div, voltage/div, frequency, and 50% crossing measurements after the hardware test.](figures/fig6_oscilloscope_waveforms.png)

### Comparison and discussion

The switch and LED test [TO CHECK: confirms/does not confirm] the truth table. With the switch-controlled input at logic 1, the output [TO CHECK: follows/does not follow] the generator waveform. With the switch at logic 0, the output [TO CHECK: remains low/does not remain low], as expected for an AND gate.

For the same header-pin assignment, Timing Analyzer reports a worst-case delay of [TO CHECK] ns. The oscilloscope gives [TO CHECK] ns for the rising edge and [TO CHECK] ns for the falling edge. The difference is [TO CHECK] ns. Exact agreement is not expected because Timing Analyzer estimates the FPGA path, while the oscilloscope measures the complete path through the I/O cells, board, probes, generator, and oscilloscope. If the edge separation is too small to measure reliably, we state this limitation instead of reporting an unsupported value.

## 7. Discussion and conclusion

The truth table and RTL waveform verify the AND function, while Quartus shows that the design uses only a small amount of combinational logic. The placement experiment tests the expected relationship between physical distance and propagation delay, but the fitter can relocate the logic and optimize the routing, so pin distance alone does not determine the final result. The constraint sweep shows that Quartus can search for a faster implementation only until the physical limit of the chosen pin assignment is reached; after that point, the slack becomes negative.

The board measurement is a system-level result, whereas Timing Analyzer reports the fitted FPGA path under a timing model. Their logical behavior should agree, but their delay values can differ because the oscilloscope includes the external signal path. The most important numerical findings were [TODO: resource count, fastest/slowest case, first failed constraint, and measured delay].

## Figures and final checks

Store additional images in a `figures/` folder beside this Markdown file, using the filenames already shown in the image links. Keep the floorplan only if it clearly shows the implemented resources; otherwise replace it with a zoomed Chip Planner capture with routing details enabled.

Before exporting the final PDF:

- [ ] Confirm group B02, all names, and all student IDs.
- [ ] Replace every `[TODO]`, `[VERIFY]`, and `[TO CHECK]`.
- [ ] Include the truth table, RTL waveform, resource table, three placement cases, constraint sweep, board truth table, and oscilloscope evidence.
- [ ] Record units and identify the Slow/Fast timing model where applicable.
- [ ] Refer to every figure and table in the surrounding text.
- [ ] Resize screenshots so the final report remains readable and within the professor's page/file-size limits.
- [ ] Export with the required filename, for example `groupB02_lab1.pdf`.

<!-- The following questions are for completing the draft, not part of the final report:
1. Confirm Sani Kumar's full student ID and all member spellings.
2. Provide the Quartus version and laboratory date.
3. Provide resource counts, pin assignments, logic locations, delays, constraints, slacks, and oscilloscope values.
4. Add the final Chip Planner, Timing Analyzer, and oscilloscope images.
-->
