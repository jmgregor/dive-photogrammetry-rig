# Firmware Architecture Document

<!--
📚 LEARNING NOTES - WHAT IS A FIRMWARE ARCHITECTURE DOCUMENT?

This document defines the embedded software that runs on the microcontroller inside
your photogrammetry rig. It answers: "What does the MCU do, how is it structured,
and how does it meet the timing requirements of the camera system?"

The word "firmware" describes software that lives in persistent memory on hardware -
it's tightly coupled to the physical device it controls. Unlike application software,
firmware must:
- Execute in real-time (timing matters at microsecond scale)
- Run on very limited resources (kilobytes of RAM, not gigabytes)
- Handle hardware I/O directly (GPIO pins, UART, SPI, I2C buses)
- Be reliable (no operating system to catch crashes - a bug hangs the device)
- Be testable without full hardware (unit tests with hardware abstraction)

Who writes this: Firmware Engineer (your embedded systems hat!)
Who reads this:
- Electrical engineer (to know what signals the MCU expects/generates)
- Camera architect (to understand how sync timing is implemented)
- Software engineer (to understand data available from firmware via serial/USB)
- Future-you debugging at 2am when it stops working

Industry context:
In professional camera systems (Canon, Sony, Nikon), firmware teams are large
and specialized. For a learning project, you'll implement a small but well-structured
firmware that demonstrates embedded systems methodology.

CRITICAL LEARNING CONTEXT:
The most important timing requirement in your system is camera synchronization.
If the firmware can't fire both cameras within ±[TBD]ms, your stereo photogrammetry
will have parallax errors. Everything in this firmware document flows from this constraint.

Foundational reading:
- "Making Embedded Systems" by Elecia White (O'Reilly) - best practical intro
- "Programming Embedded Systems" by Michael Barr
- Arduino documentation → MicroPython → bare metal (your learning progression)
-->

**Document Status:** [Not Started / Draft / In Review / Approved]  
**Version:** 0.1  
**Last Updated:** 2026-02-13  
**Owner:** [Your Name] - Firmware Engineer  
**Phase:** 0 - Project Definition

---

## ⚠️ PREREQUISITES BEFORE FILLING THIS DOCUMENT

<!--
📚 LEARNING: Firmware architecture cannot be defined until you know what hardware it runs on.
This is one of the last architecture documents to complete.
-->

- [ ] `01_Requirements.md` completed (timing and control requirements defined)
- [ ] `02_System_Architecture.md` reviewed (understand control subsystem role)
- [ ] `03_Camera_Architecture.md` reviewed (understand sync timing requirement REQ-SYNC-*)
- [ ] `04_Electrical_Design.md` reviewed (understand hardware interfaces - GPIO, UART, etc.)
- [ ] ADR-003: Microcontroller Selection completed (MCU family defines what's possible)
- [ ] ADR-004: Trigger Mechanism completed (defines what firmware must implement)
- [ ] Camera trigger interface researched (voltage, timing, pulse width from camera manual)
- [ ] Sync accuracy requirement confirmed (drives real-time design decisions)

**Until MCU is selected (ADR-003), all register-level and timing details are [TBD].**

---

## Document Purpose

This document defines the firmware architecture for the Underwater Photogrammetry Rig, including:
- System state machine design
- Timing architecture for camera synchronization
- Hardware abstraction layer (HAL) design
- Communication interfaces (USB/serial to host computer)
- Power management strategy
- Error handling and fault recovery
- Testing and debugging approach

**Related Documents:**
- `01_Requirements.md` - Timing and control requirements (REQ-SYNC-*, REQ-CTRL-*)
- `03_Camera_Architecture.md` - Camera sync timing requirements (what firmware must achieve)
- `04_Electrical_Design.md` - Hardware it runs on (GPIO assignments, voltage levels)
- `07_Software_Pipeline.md` - Host computer receives data from firmware via USB
- `09_Test_Plan.md` - Firmware test cases
- `docs/decision_log/ADR-003_Microcontroller.md` - MCU decision
- `docs/decision_log/ADR-004_Trigger_Mechanism.md` - Trigger decision

---

## Table of Contents

1. [Requirements Summary](#1-requirements-summary)
2. [Microcontroller Selection Context](#2-microcontroller-selection-context)
3. [System State Machine](#3-system-state-machine)
4. [Timing Architecture](#4-timing-architecture)
5. [Hardware Abstraction Layer](#5-hardware-abstraction-layer)
6. [Camera Trigger Module](#6-camera-trigger-module)
7. [Communication Interface](#7-communication-interface)
8. [Power Management](#8-power-management)
9. [Error Handling and Fault Recovery](#9-error-handling-and-fault-recovery)
10. [Testing Strategy](#10-testing-strategy)
11. [Development Environment](#11-development-environment)
12. [Interface Specifications](#12-interface-specifications)
13. [Open Questions](#13-open-questions)
14. [Next Steps](#14-next-steps)

---

## 1. Requirements Summary

<!--
📚 LEARNING: The most critical requirements for firmware are timing requirements.
They are often the hardest to meet and drive the most architectural decisions.

For your system, the key timing requirement is:
"Both cameras must receive their trigger signal within ±X ms of each other."

This one requirement drives:
- MCU selection (does it have hardware timers with enough resolution?)
- Programming language choice (C/C++ for determinism vs MicroPython for ease)
- OS choice (bare metal vs RTOS for scheduling guarantees)
- Trigger mechanism choice (hardware vs software triggering)

Everything else is secondary to getting sync right.
-->

### 1.1 Driving Firmware Requirements

| Req ID | Requirement | Firmware Implication | Priority |
|:-------|:------------|:---------------------|:---------|
| REQ-SYNC-001 | Sync accuracy ±[TBD] ms | Drives timer resolution and architecture | CRITICAL |
| REQ-CTRL-001 | [TBD - trigger initiation] | User interface to start capture | High |
| REQ-CTRL-002 | [TBD - burst mode] | Timer-based auto trigger sequence | High |
| REQ-CTRL-003 | [TBD - status indication] | LED/display output | Medium |
| REQ-CTRL-004 | [TBD - camera ready detect] | Input from camera ready signal | Medium |
| REQ-CTRL-005 | [TBD - session logging] | Metadata to host computer | Low |
| REQ-PWR-001 | [TBD - battery life] | Sleep/wake power modes | Medium |
| REQ-SAFE-001 | [TBD - safe shutdown] | Protect cameras on power loss | High |

<!--
💡 TIP: The sync accuracy requirement (REQ-SYNC-001) is the most important single
number in this entire document. Before writing any firmware, you must know this value.
Without it, you cannot evaluate whether your MCU choice is adequate.

Research this first:
- What sync error do photogrammetry papers report as acceptable?
- What do commercial stereo rigs achieve?
- What does your specific camera model's trigger lag variance look like?
-->

### 1.2 Non-Functional Firmware Requirements

| Requirement | Target | Notes |
|:------------|:-------|:------|
| Boot time | < [TBD] seconds | Time from power-on to ready state |
| Trigger latency | < [TBD] ms | Time from button press to first trigger pulse |
| Trigger jitter | < [TBD] µs | Variation between triggers (sync accuracy) |
| Memory usage | < [TBD] % RAM | Leave headroom for debugging |
| Power draw (active) | < [TBD] mA | MCU + peripherals active |
| Power draw (idle) | < [TBD] mA | Between trigger sequences |

---

## 2. Microcontroller Selection Context

<!--
📚 LEARNING: MICROCONTROLLER FAMILIES FOR THIS APPLICATION

Choosing an MCU is ADR-003. This section explains the tradeoffs to guide that decision.
The key requirements that drive MCU selection:
1. Timer resolution: Can it achieve ±[TBD] µs sync accuracy?
2. I/O: Enough GPIO pins for trigger outputs, inputs, LEDs, UART?
3. Communication: USB or UART for host connection?
4. Development environment: Arduino? MicroPython? Bare C?
5. Cost and availability
6. Your learning goal (what do you want to learn?)

MCU FAMILIES TO CONSIDER:

Arduino Uno/Nano (ATmega328P):
- Pros: Simple, huge community, tons of tutorials, cheap (~$5)
- Cons: 8-bit, 16MHz, limited timers, no USB (needs separate chip), low RAM
- Timer resolution: 62.5ns at 16MHz (adequate for most sync needs)
- Best for: Learning basics, simple trigger control
- Community: r/arduino, arduino.cc forums

Arduino Mega (ATmega2560):
- Pros: More I/O, more timers, familiar environment
- Cons: Same limitations as Uno but bigger
- Use if: You need more GPIO than Uno provides

ESP32 (various boards):
- Pros: Dual-core, WiFi+Bluetooth built-in, 240MHz, rich peripherals
- Cons: More complex, 3.3V logic (level shifting needed for 5V cameras)
- Timer resolution: ~4ns at 240MHz (overkill for sync, but gives margin)
- WiFi: Could allow wireless trigger or status reporting
- Best for: If you want to learn modern embedded development

Raspberry Pi Pico (RP2040):
- Pros: Dual-core ARM Cortex-M0+, PIO state machines (unique!), native USB, very cheap (~$4)
- Cons: 3.3V logic, newer ecosystem
- PIO (Programmable I/O): Can implement custom timing protocols in hardware
- Timer resolution: 1µs hardware timer, PIO achieves sub-µs
- Best for: Learning ARM Cortex, precise timing with PIO
- This may be the best choice for precision sync

Teensy 4.x (NXP iMXRT):
- Pros: Incredibly fast (600MHz), excellent USB, very precise timers
- Cons: More expensive (~$30), overkill for simple trigger
- Best for: If you need absolute maximum timing precision

💡 TIP: For your sync accuracy requirement, almost any MCU with hardware timers
will work. The critical issue is NOT the timer resolution - it's the trigger
mechanism (IR vs wired vs optical). A hardware-triggered camera sync is deterministic.
A software loop trying to toggle GPIO in sequence is not.

Hardware trigger (one signal fans out to both cameras) = inherently synchronized.
Software trigger (two separate GPIO outputs in sequence) = introduces jitter.

See ADR-004 (Trigger Mechanism) - this choice may make MCU selection irrelevant
from a timing perspective.
-->

### 2.1 Selected Microcontroller

**ADR Reference:** `docs/decision_log/ADR-003_Microcontroller.md`  
**Selected MCU:** [TBD - complete ADR-003 first]  
**Development Board:** [TBD]  
**Clock Speed:** [TBD] MHz  
**Timer Resolution:** [TBD] ns  

### 2.2 MCU Resource Inventory

<!--
📚 LEARNING: Resource budgeting is critical for embedded systems.
Unlike a PC with gigabytes of RAM, your MCU may have 2-256KB of RAM and flash.
Running out of either causes crashes, usually at the worst possible moment.
Budget resources before writing code.
-->

| Resource | Available | Required | Margin |
|:---------|:---------:|:--------:|:------:|
| Flash (program storage) | [TBD] KB | [TBD] KB | [TBD] KB |
| RAM (runtime memory) | [TBD] KB | [TBD] KB | [TBD] KB |
| Timer/Counter modules | [TBD] | [TBD] needed | [TBD] |
| GPIO pins | [TBD] | [TBD] needed | [TBD] |
| UART interfaces | [TBD] | [TBD] needed | [TBD] |
| SPI/I2C interfaces | [TBD] | [TBD] needed | [TBD] |
| USB interface | [Yes/No] | [TBD] | [TBD] |
| ADC channels | [TBD] | [TBD] | [TBD] |

### 2.3 GPIO Pin Assignment

<!--
📚 LEARNING: Plan your GPIO pin assignments before writing code.
Changing pin assignments later requires code and schematic changes simultaneously.
A GPIO assignment table is the firmware-hardware interface contract.
Every signal in 04_Electrical_Design.md should appear here.
-->

| Pin | Direction | Function | Signal Name | Notes |
|:----|:---------:|:---------|:------------|:------|
| [TBD] | Output | Camera 1 trigger | TRIG_CAM1 | See ADR-004 for signal spec |
| [TBD] | Output | Camera 2 trigger | TRIG_CAM2 | See ADR-004 for signal spec |
| [TBD] | Output | Status LED green | LED_STATUS_G | |
| [TBD] | Output | Status LED red | LED_STATUS_R | |
| [TBD] | Input | Trigger button | BTN_TRIGGER | Pull-up, active low |
| [TBD] | Input | Mode button | BTN_MODE | Pull-up, active low |
| [TBD] | Input | Camera 1 ready | CAM1_READY | Optional - if camera has ready output |
| [TBD] | Input | Camera 2 ready | CAM2_READY | Optional |
| [TBD] | Input | Battery voltage | VBAT_SENSE | ADC input for battery monitoring |
| [TBD] | UART TX | Host serial | UART_TX | To host computer / USB converter |
| [TBD] | UART RX | Host serial | UART_RX | From host computer |

---

## 3. System State Machine

<!--
📚 LEARNING: STATE MACHINES - THE CORE OF EMBEDDED FIRMWARE

A state machine is one of the most powerful concepts in embedded systems programming.
Instead of spaghetti code with nested if/else, a state machine:
- Defines STATES (what mode is the system in?)
- Defines EVENTS (what can happen to cause a state transition?)
- Defines TRANSITIONS (given state S and event E, what is the next state?)
- Defines ACTIONS (what does the firmware do on entry/exit/transition?)

Benefits:
- Predictable behavior (given same inputs, always same outputs)
- Easy to test (test each state and transition independently)
- Easy to debug (current state tells you exactly what system should be doing)
- Handles edge cases (what happens if button pressed while trigger fires?)

This is the single most important design decision in your firmware.
Draw the state machine BEFORE writing any code.

Your rig probably has states roughly like:
BOOT → SELF_TEST → IDLE → ARMED → TRIGGERING → COOLDOWN → IDLE
                     ↓                              ↓
                   ERROR ←───────────────────────────
-->

### 3.1 State Definitions

**State: BOOT**
```
Entry condition: Power applied
Exit condition: Self-test passes → SELF_TEST
Purpose: Initialize hardware, load settings from non-volatile memory
Actions on entry: Hardware init, LED all on briefly
Timeout: [TBD] ms → ERROR if hardware init fails
```

**State: SELF_TEST**
```
Entry condition: Boot complete
Exit condition: All checks pass → IDLE; Any check fails → ERROR
Purpose: Verify all subsystems are functional
Checks:
  - Camera 1 trigger circuit continuity [TBD - how to detect?]
  - Camera 2 trigger circuit continuity [TBD]
  - Battery voltage above minimum threshold
  - UART communication ready
  - [TBD - additional checks]
Actions on entry: Run all checks, report results via UART
Timeout: [TBD] ms
```

**State: IDLE**
```
Entry condition: Self-test passes, or return from COOLDOWN
Exit condition: BTN_TRIGGER pressed (brief) → ARMED; 
               BTN_TRIGGER held → BURST_CONFIG;
               Battery low → LOW_BATTERY
Purpose: Waiting for operator command, low power mode if possible
LED: [TBD - green slow blink? solid?]
Actions on entry: Enter idle/low-power mode, enable wake interrupts
```

**State: ARMED**
```
Entry condition: BTN_TRIGGER brief press from IDLE
Exit condition: BTN_TRIGGER pressed → TRIGGERING;
               BTN_MODE pressed → IDLE (disarm);
               Timeout [TBD] s → IDLE (auto-disarm)
Purpose: Operator has committed to taking photos, final readiness check
LED: [TBD - rapid green blink?]
Actions on entry: Verify cameras ready (if camera ready signal available)
                  Enable high-precision trigger timer
Notes: Could be omitted for simpler "press to trigger immediately" design
```

**State: TRIGGERING**
```
Entry condition: BTN_TRIGGER in ARMED state
Exit condition: Trigger sequence complete → COOLDOWN
Purpose: Execute the camera trigger sequence
Actions:
  1. Record timestamp T0
  2. Assert TRIG_CAM1 (or combined trigger signal per ADR-004)
  3. After [TBD] µs, assert TRIG_CAM2 (if not simultaneous hardware trigger)
  4. After [TBD] ms, deassert both triggers
  5. Log: timestamp, trigger sequence, any errors
  6. Transmit log entry via UART
LED: [TBD - flash white? flash green?]
Duration: [TBD] ms (one trigger cycle)
```

**State: COOLDOWN**
```
Entry condition: TRIGGERING complete
Exit condition: Cooldown timer expired → IDLE
Purpose: Allow cameras to write image to card before next trigger
Duration: [TBD] ms (depends on camera write speed - research needed!)
LED: [TBD - amber?]
Notes: If cameras support "ready" output signal, could exit on CAM_READY instead of timer
```

**State: ERROR**
```
Entry condition: Any fault detected
Exit condition: BTN_MODE held [TBD] s → IDLE (reset);
               Power cycle → BOOT
Purpose: Safe state - do not trigger cameras while fault present
Actions on entry: Log error code via UART, disable trigger outputs
LED: Rapid red blink
Error codes: [TBD - define error code table]
```

**State: BURST_MODE**
```
Entry condition: BTN_TRIGGER held from IDLE
Exit condition: BTN_TRIGGER pressed again → stop burst → IDLE
Purpose: Periodic auto-triggering for diver swimming transects
Auto-trigger interval: [TBD] ms (configurable?)
Actions: Repeat TRIGGERING → COOLDOWN → TRIGGERING cycle automatically
Notes: Very useful for survey dives - diver swims at constant speed, rig triggers automatically
```

### 3.2 State Machine Diagram

<!--
💡 TIP: Draw this diagram BEFORE writing firmware.
Use draw.io, Lucidchart, or even pencil/paper.
A state machine diagram makes the design reviewable without reading code.
Insert photo of diagram here, or use a text-based representation:
-->

```
                    Power On
                       |
                       ▼
                   [BOOT] ─── fail ──► [ERROR]
                       |
                    pass
                       |
                       ▼
                 [SELF_TEST] ─── fail ──► [ERROR]
                       |
                    pass
                       |
                       ▼
         ┌────────► [IDLE] ◄────────────────────┐
         │              |                        │
         │         btn_brief                     │
         │              |                        │
         │              ▼                        │
         │         [ARMED] ─── btn_mode ─────────┤
         │              |                        │
         │         btn_trigger                   │
         │              |                        │
         │              ▼                        │
         │        [TRIGGERING]                   │
         │              |                        │
         │           complete                    │
         │              |                        │
         │              ▼                        │
         │         [COOLDOWN] ─── timer done ────┘
         │
         └────── btn_mode (from ERROR)
                    [ERROR]
```

---

## 4. Timing Architecture

<!--
📚 LEARNING: TIMING IS EVERYTHING IN EMBEDDED SYSTEMS

Your sync requirement (REQ-SYNC-001) says cameras must be triggered within ±[TBD] ms.
This section defines HOW firmware achieves that timing.

KEY CONCEPTS:

Hardware Timer vs Software Delay:
  Software delay (busy wait): CPU counts loops. JITTER IS UNPREDICTABLE.
  Hardware timer (interrupt): Hardware timer counts, fires interrupt when done. DETERMINISTIC.
  
  For sync accuracy, you MUST use hardware timers, not software delays.
  Never use delay() in an Arduino for timing-critical code!

Interrupt Service Routines (ISRs):
  When a hardware event occurs (timer expires, GPIO changes), CPU stops what it's doing
  and executes the ISR. After ISR completes, CPU resumes.
  ISRs must be:
  - Short (< a few microseconds ideally)
  - Non-blocking (no while loops, no delay())
  - Careful about shared data (use volatile, disable interrupts for multi-byte reads)

Real-time constraints:
  "Real-time" does NOT mean "fast." It means "deterministic" - guaranteed to complete
  within a defined time.
  
  Soft real-time: Missing deadline causes degraded performance (streaming audio glitch)
  Hard real-time: Missing deadline causes system failure (airbag doesn't deploy)
  
  Your sync requirement is HARD real-time for camera triggering.

Interrupt Priority:
  When multiple interrupts fire simultaneously, which wins?
  You must define priority for all interrupts in the system.
-->

### 4.1 Timing Requirements Summary

| Event | Timing Requirement | Mechanism | Notes |
|:------|:-------------------|:----------|:------|
| Trigger pulse width | [TBD] µs | Hardware timer | Per camera manual |
| CAM1 to CAM2 delay | ≤ [TBD] µs | Hardware timer | Sync accuracy |
| Button debounce | [TBD] ms | Software timer | Prevent false triggers |
| Cooldown period | [TBD] ms | Software timer | Camera write time |
| Auto-trigger interval | [TBD] ms | Hardware timer | Burst mode |
| LED blink period | [TBD] ms | Software timer | Status indication |

<!--
💡 TIP: The "CAM1 to CAM2 delay" row is the most critical.
If ADR-004 selects a hardware trigger (one signal goes to both cameras simultaneously),
this delay is zero by design - no firmware timing needed for sync!
If ADR-004 selects software triggering, you must achieve this in firmware.
-->

### 4.2 Timer Resource Allocation

<!--
📚 LEARNING: MCUs have a limited number of hardware timer/counter modules.
Each timer can usually only do one thing at a time.
Plan which timer does what BEFORE writing code.
-->

| Timer | MCU Resource | Function | Resolution Needed |
|:------|:------------|:---------|:-----------------|
| Trigger pulse | Timer [TBD] | Measure/control trigger pulse width | µs |
| Sync delay | Timer [TBD] | CAM1→CAM2 delay (if software sync) | µs |
| Cooldown | Timer [TBD] or systick | Cooldown state timing | ms |
| Burst interval | Timer [TBD] | Auto-trigger period | ms |
| Systick | System timer | General OS/scheduler tick | ms |

### 4.3 Interrupt Priority Table

| Priority | Source | ISR Handler | Max ISR Duration |
|:---------|:-------|:-----------|:----------------|
| Highest | [TBD] | Trigger timing | [TBD] µs |
| [TBD] | Button inputs | Button debounce | [TBD] µs |
| [TBD] | UART receive | Command receive | [TBD] µs |
| Lowest | Systick | Scheduler tick | [TBD] µs |

---

## 5. Hardware Abstraction Layer

<!--
📚 LEARNING: THE HARDWARE ABSTRACTION LAYER (HAL)

A HAL separates what you WANT TO DO from HOW THE HARDWARE DOES IT.

Without HAL:
  // Toggle trigger pin on Arduino
  PORTB |= (1 << PB0);  // Hardware-specific register access
  // Move to different MCU = rewrite all this code

With HAL:
  trigger_set_high(TRIGGER_CAM1);  // Platform-agnostic function
  // Move to different MCU = only rewrite the HAL implementation

Benefits:
  - Portable code (easier to change MCU later)
  - Testable code (mock HAL for unit testing without hardware)
  - Readable code (business logic is clear, hardware details hidden)
  - Maintainable code (hardware changes don't require rewriting everything)

Industry practice: All professional embedded firmware uses some form of HAL.
Arduino library = simple HAL. STM32 HAL = complex HAL. CMSIS = low-level HAL.

For your project: define a simple HAL that lets you write application code
without worrying about which pin is which register on which MCU.
-->

### 5.1 HAL Module Definitions

**hal_gpio.h** - Digital I/O abstraction:
```c
// Example HAL interface (adapt to your MCU and language)

// Initialize all GPIO
void hal_gpio_init(void);

// Trigger outputs
void hal_trigger_cam1_set(bool level);   // true = HIGH, false = LOW
void hal_trigger_cam2_set(bool level);

// Button inputs (with debounce)
bool hal_button_trigger_read(void);      // true = pressed
bool hal_button_mode_read(void);

// Status LEDs
void hal_led_status_set(led_color_t color, led_mode_t mode);
// led_color_t: LED_OFF, LED_GREEN, LED_RED, LED_AMBER
// led_mode_t: LED_SOLID, LED_BLINK_SLOW, LED_BLINK_FAST, LED_FLASH
```

**hal_timer.h** - Hardware timer abstraction:
```c
// Microsecond-resolution timer for trigger timing
void hal_timer_trigger_start(uint32_t delay_us, void (*callback)(void));
void hal_timer_trigger_stop(void);

// Millisecond-resolution timer for state machine timing
void hal_timer_ms_start(uint32_t delay_ms, void (*callback)(void));
void hal_timer_ms_stop(void);

// Timestamp for logging
uint32_t hal_timestamp_us(void);   // Microseconds since boot
```

**hal_uart.h** - Serial communication abstraction:
```c
// UART for host communication
void hal_uart_init(uint32_t baud_rate);
void hal_uart_send(const char* message);
bool hal_uart_receive(char* buffer, uint8_t max_len, uint32_t timeout_ms);
bool hal_uart_available(void);
```

**hal_adc.h** - Analog-to-digital conversion:
```c
// Battery voltage monitoring
void hal_adc_init(void);
uint16_t hal_adc_read_battery_mv(void);  // Returns millivolts
```

### 5.2 HAL Implementation Strategy

<!--
📚 LEARNING: You'll write TWO implementations of the HAL:
1. Production HAL: Real hardware (GPIO registers, timer peripherals)
2. Mock/Test HAL: Fake hardware for unit testing on your PC

This is called "Dependency Injection" in software engineering.
The application code doesn't care which HAL it's running on.
-->

**Platform:** [TBD - depends on ADR-003 MCU selection]  
**Programming language:** [TBD - C? C++? MicroPython? Arduino?]  
**Build system:** [TBD - Arduino IDE? PlatformIO? Makefile?]

<!--
💡 TIP: PlatformIO (platformio.org) is strongly recommended over Arduino IDE.
- Works with VS Code (much better editor)
- Supports dozens of MCU platforms
- Better library management
- Unit testing support
- Works for Arduino, ESP32, RP2040, STM32, etc.

If your goal is to learn professional embedded development, PlatformIO
is closer to real industry practice than the Arduino IDE.
-->

---

## 6. Camera Trigger Module

<!--
📚 LEARNING: This is the most technically critical module in your firmware.
Everything else is scaffolding - this is the thing that actually takes the photos.

The trigger module must:
1. Generate correct electrical trigger signal (per camera manual - see ADR-004)
2. Achieve sync accuracy requirement (REQ-SYNC-001)
3. Respect camera timing constraints (minimum re-trigger interval, etc.)
4. Handle errors gracefully (camera not responding)
5. Log trigger events for debugging and correlation with images
-->

### 6.1 Trigger Signal Specification

<!--
📚 LEARNING: Read your camera's technical specifications or hardware hacking docs.
Every camera model has a specific trigger interface - some use:
- Shutter cable (2.5mm or 3.5mm TRS connector) - most common for DSLRs
- IR remote control signal (infrared LED signal)
- USB remote shutter (vendor-specific protocol over USB)
- WiFi/Bluetooth remote (high latency, not suitable for precision sync)
- Hot shoe signal (for external flash sync, can sometimes be repurposed)

For GoPro: USB-C remote shutter or IR remote (IR timing is approximate)
For Sony: Multi-terminal remote shutter (well documented)
For Canon: 2.5mm or N3 remote shutter
For Raspberry Pi camera: Direct CSI interface (very precise, software controlled)

The signal specification comes from your camera choice (ADR-001) and 
trigger mechanism choice (ADR-004). Fill in after those decisions.
-->

**Camera model:** [TBD - see ADR-001]  
**Trigger interface:** [TBD - see ADR-004]  
**Trigger signal type:** [TBD - e.g., active-low voltage pulse, IR code, etc.]  
**Trigger pulse width:** [TBD] µs (from camera documentation)  
**Minimum re-trigger interval:** [TBD] ms (camera recycle time)  
**Logic voltage level:** [TBD] V (critical - must match camera input!)

<!--
⚠️ COMMON MISTAKE: Applying 5V signal to camera with 3.3V trigger input.
Damages camera trigger circuit. Always check camera input voltage spec.
Add level-shifting circuit if needed (see 04_Electrical_Design.md).
-->

### 6.2 Sync Implementation Strategy

<!--
📚 LEARNING: TWO FUNDAMENTALLY DIFFERENT SYNC APPROACHES

Strategy A: Hardware Fan-Out (best for sync accuracy)
  - One MCU output → signal splitter/buffer → both cameras
  - Both cameras receive IDENTICAL signal at same time
  - Sync error = electrical propagation delay ≈ nanoseconds
  - Requires: both cameras have compatible trigger inputs
  - Requires: matching cable lengths (each ns = 20cm in cable)
  - This is how professional systems work

Strategy B: Sequential Software Trigger (acceptable if jitter requirement is loose)
  - MCU fires CAM1 trigger: PORTB |= (1 << CAM1_PIN);
  - MCU fires CAM2 trigger: PORTB |= (1 << CAM2_PIN);
  - If done in same instruction: ~62ns at 16MHz (likely fine)
  - If done with function calls between: µs jitter possible
  - If interrupt occurs between: ms jitter possible!
  - Requires: careful interrupt management during trigger sequence

Strategy C: Hardware Timer Cascade (intermediate option)
  - Timer 1 triggers CAM1, also starts Timer 2
  - Timer 2 fires at T+[exact delay], triggers CAM2
  - Deterministic timing, adjustable relative delay
  - Use if cameras need separate trigger signals at slightly different times

Which strategy is correct depends on ADR-004.
Document the chosen strategy and justify it against REQ-SYNC-001.
-->

**Sync strategy:** [TBD - see ADR-004]  
**Expected sync error:** [TBD] µs  
**Sync requirement (REQ-SYNC-001):** [TBD] ms  
**Margin:** [TBD] (sync requirement - expected error)

### 6.3 Trigger Sequence Code Design

```c
// Pseudocode - fill in with real code after MCU and language selected

typedef struct {
    uint32_t timestamp_us;       // When trigger fired
    uint8_t  sequence_number;    // Which shot this was
    bool     cam1_ack;           // Camera 1 confirmed trigger (if detectable)
    bool     cam2_ack;           // Camera 2 confirmed trigger (if detectable)
    uint8_t  error_flags;        // Any errors during this trigger
} trigger_event_t;

// Called when trigger is requested (from state machine)
trigger_result_t trigger_execute(void) {
    // 1. Check preconditions
    if (!camera_is_ready()) return TRIGGER_ERROR_NOT_READY;
    
    // 2. Record timestamp
    trigger_event.timestamp_us = hal_timestamp_us();
    
    // 3. Execute trigger (strategy TBD from ADR-004)
    [TBD - hardware or software sync, see Section 6.2]
    
    // 4. Log event
    uart_log_trigger_event(&trigger_event);
    
    // 5. Increment sequence counter
    trigger_event.sequence_number++;
    
    return TRIGGER_SUCCESS;
}
```

---

## 7. Communication Interface

<!--
📚 LEARNING: WHY DOES FIRMWARE NEED TO COMMUNICATE WITH A HOST COMPUTER?

Your firmware should report back to your host computer:
1. Every trigger event with timestamp and sequence number
2. Battery voltage
3. Error conditions
4. System state changes

This data lets you:
- Correlate trigger timestamps with image files (which image was shot when?)
- Monitor battery life during dive
- Debug problems after a dive (review the log)
- Feed metadata into your software pipeline (07_Software_Pipeline.md)

COMMUNICATION OPTIONS:

USB Serial (CDC):
- MCU appears as a serial port to PC
- Simple, fast, reliable
- Requires USB-capable MCU or USB-UART bridge chip
- Protocol: text-based or binary frames

Bluetooth (ESP32 / BLE module):
- Wireless! Could transmit dive data in real-time via surface tether
- More complex to implement
- Higher power consumption
- Probably overkill for V1

WiFi (ESP32):
- Could send data wirelessly to surface
- Complex, battery hungry
- Interesting for future version

For V1: USB serial is recommended. Simple, reliable, easy to debug.
-->

### 7.1 Communication Protocol

**Physical interface:** [TBD - USB Serial? UART with USB converter?]  
**Baud rate:** [TBD - 9600? 115200?]  
**Protocol type:** [TBD - text (human readable) or binary frames?]

<!--
💡 TIP: Start with text-based protocol (human readable).
It's slower but MUCH easier to debug - you can open a serial terminal and
read messages directly. Example:

TRIGGER,0001,1708456789123456,OK,OK
STATUS,IDLE,4100mV,23C
ERROR,E007,CAMERA_TIMEOUT

Binary framing is faster and more compact, but harder to debug.
Switch to binary only if you hit performance issues (unlikely for this application).
-->

### 7.2 Message Definitions

**Trigger event message:**
```
Format: TRIG,<seq>,<timestamp_us>,<cam1_status>,<cam2_status>\r\n
Example: TRIG,0047,1708456789123456,OK,OK\r\n
Fields:
  seq: 4-digit sequence number (0001-9999, wraps)
  timestamp_us: microseconds since boot (correlates with image EXIF time)
  cam1_status: OK | ERR | TIMEOUT
  cam2_status: OK | ERR | TIMEOUT
```

**Status message (periodic heartbeat):**
```
Format: STAT,<state>,<battery_mv>,<temp_c>,<seq_count>\r\n
Example: STAT,IDLE,4050,18,0047\r\n
Interval: every [TBD] seconds
```

**Error message:**
```
Format: ERR,<code>,<description>\r\n
Example: ERR,E001,CAMERA1_NOT_READY\r\n
```

**Boot message:**
```
Format: BOOT,<firmware_version>,<build_date>,<mcuid>\r\n
Example: BOOT,0.1.0,2026-03-01,XXXXXXXX\r\n
Sent once at startup
```

### 7.3 Host-Side Interface

<!--
📚 LEARNING: The host computer (your PC running post-processing software)
receives these messages and can use them to:
- Build a trigger log (timestamp → sequence number mapping)
- Detect missed triggers or errors
- Feed metadata into photogrammetry pipeline

Your 07_Software_Pipeline.md should include a module that reads this serial log
and correlates it with image files. The trigger timestamp and sequence number
are the key link between "what the firmware did" and "which images resulted."
-->

**Host software responsibility:** See `07_Software_Pipeline.md` - Ingest module  
**Log file format:** [TBD - CSV? JSON?]  
**Real-time monitoring:** Optional - terminal can connect to serial port during dive

---

## 8. Power Management

<!--
📚 LEARNING: BATTERY LIFE IN EMBEDDED SYSTEMS

Your rig runs on battery. Power management determines dive duration.
The MCU itself usually draws very little power (1-50mA active, <1mA sleep).
But if it keeps peripherals active all the time, that adds up.

Power states typically available:
- ACTIVE: Full speed, all peripherals on (~50-200mA for MCU+peripherals)
- SLEEP: CPU halted, RAM retained, woken by interrupt (~5-20mA)
- DEEP SLEEP: Most peripherals off, only RTC/timer running (~0.1-1mA)

For your rig:
- During a dive, you spend most time in ARMED or IDLE state (waiting to trigger)
- Sleep mode in IDLE state could significantly extend battery life
- Must wake up fast when button pressed (< 100ms acceptable)
- Power consumption budget lives in 04_Electrical_Design.md
-->

### 8.1 Power State Mapping

| Firmware State | MCU Power Mode | Active Peripherals | Estimated Current |
|:--------------|:--------------|:-------------------|:-----------------:|
| BOOT | ACTIVE | All | [TBD] mA |
| SELF_TEST | ACTIVE | All | [TBD] mA |
| IDLE | SLEEP | Wake timer, button interrupt | [TBD] mA |
| ARMED | ACTIVE | Timer, buttons, LED | [TBD] mA |
| TRIGGERING | ACTIVE | Timer, trigger outputs | [TBD] mA |
| COOLDOWN | ACTIVE or SLEEP | LED | [TBD] mA |
| ERROR | ACTIVE | LED, UART | [TBD] mA |

### 8.2 Battery Monitoring

<!--
📚 LEARNING: Monitor battery voltage to:
1. Warn user before battery is critically low
2. Prevent damage to LiPo cells (over-discharge destroys them)
3. Log data for understanding battery life vs. dive profile

Voltage thresholds (LiPo cell typical values - verify for your specific cell):
- Full: 4.2V per cell
- Operating: 3.7V nominal
- Warning: 3.5V (report LOW_BATTERY, finish current dive soon)
- Critical: 3.2V (safe shutdown, don't trigger anymore)
- Minimum: 3.0V (under this = permanent cell damage, avoid!)
-->

**Battery monitoring sample rate:** Every [TBD] seconds  
**Low battery threshold:** [TBD] mV  
**Critical battery threshold:** [TBD] mV  
**Action on low battery:** Report STATUS message, LED amber  
**Action on critical:** Stop accepting trigger commands, report ERROR

---

## 9. Error Handling and Fault Recovery

<!--
📚 LEARNING: DEFENSIVE PROGRAMMING FOR EMBEDDED SYSTEMS

"What could go wrong?" should drive your error handling design.
In embedded systems, errors often manifest as hardware failures, not software exceptions.
A robust firmware handles:
- Button stuck/bouncing (debounce, timeout detection)
- Camera not responding (timeout waiting for ready signal)
- Communication loss with host (watchdog timer)
- Battery failure (voltage monitoring)
- Stack overflow (watchdog + safe restart)
- [TBD] Add more as you think through the design

WATCHDOG TIMER:
A special hardware timer that resets the MCU if the firmware doesn't "pet" it regularly.
If firmware gets stuck in an infinite loop, the watchdog fires and resets the system.
This is your last line of defense against firmware hangs.
Always implement a watchdog in production firmware.
-->

### 9.1 Error Code Table

| Code | Name | Cause | Recovery Action |
|:-----|:-----|:------|:----------------|
| E001 | BOOT_FAIL | Hardware init failed | Power cycle required |
| E002 | CAM1_TIMEOUT | Camera 1 trigger no response | Continue without CAM1, log error |
| E003 | CAM2_TIMEOUT | Camera 2 trigger no response | Continue without CAM2, log error |
| E004 | BATTERY_LOW | Voltage < warning threshold | Warn via LED + UART, continue |
| E005 | BATTERY_CRITICAL | Voltage < critical threshold | Disable trigger, safe shutdown |
| E006 | UART_OVERFLOW | Receive buffer overflow | Clear buffer, log overflow |
| E007 | WATCHDOG_RESET | Firmware hang detected | Log, restart from BOOT |
| E008 | SYNC_VIOLATION | Sync timing exceeded spec | Log, continue (data quality warning) |
| [TBD] | [TBD] | [TBD] | [TBD] |

### 9.2 Watchdog Configuration

**Watchdog timeout:** [TBD] ms  
**Pet interval:** [TBD] ms (< timeout × 0.5)  
**Pet location in code:** Main loop and inside long state durations

---

## 10. Testing Strategy

<!--
📚 LEARNING: FIRMWARE TESTING WITHOUT HARDWARE

You can test most firmware logic WITHOUT having the physical hardware.
This is called "off-target testing" or "unit testing."

How it works:
1. Write your application code against the HAL interface (not hardware directly)
2. Write a "mock HAL" that simulates hardware on your PC
3. Run unit tests on your PC (fast feedback loop)
4. Only do hardware-in-the-loop testing for HAL implementation and integration

Tools:
- Unity: Lightweight C unit testing framework (very popular in embedded)
- CMock: Auto-generates mock functions from header files
- PlatformIO: Supports running tests on both host and target
- GoogleTest: C++ option, more features

Benefits:
- Find bugs in business logic without any hardware
- Fast iteration (compile + test in seconds vs. flash + test in minutes)
- Automated regression testing (run all tests after every code change)
-->

### 10.1 Test Levels

**Unit Tests (run on PC, no hardware needed):**
- State machine logic (all transitions)
- Trigger sequencing (timing logic)
- Message formatting (UART messages)
- Error detection logic
- Battery voltage thresholds
- Button debounce algorithm

**Hardware Integration Tests (require actual MCU):**
- GPIO timing measurements (oscilloscope verification)
- UART communication with host
- Interrupt latency measurement
- Power consumption measurement
- Watchdog timer behavior

**System Tests (full rig assembled):**
- Full trigger sequence with cameras
- Sync accuracy measurement (oscilloscope on both trigger wires)
- Battery life test
- See `09_Test_Plan.md` TC-FW-* series

### 10.2 Sync Accuracy Test

<!--
📚 LEARNING: The only way to KNOW your sync accuracy is to measure it.
Claims without measurements are not engineering - they're guessing.

Equipment needed: Oscilloscope with 2 channels
- CH1: Camera 1 trigger signal
- CH2: Camera 2 trigger signal
- Measure: time from CH1 edge to CH2 edge
- Repeat 100+ times, calculate mean and standard deviation
- Compare to REQ-SYNC-001

If you don't have an oscilloscope:
- Most MCUs can measure their own GPIO timing using timer captures
- Log the capture timestamps and calculate sync error in firmware
- This is less accurate but better than nothing
-->

**Test method:** Oscilloscope measurement of trigger edges  
**Test equipment:** Oscilloscope, 2 probes, [TBD] - what connection point to measure  
**Sample size:** 100 trigger events minimum  
**Pass criteria:** All events within ±[TBD] ms (REQ-SYNC-001)  
**Test location in test plan:** TC-FW-010 in `09_Test_Plan.md`

---

## 11. Development Environment

<!--
📚 LEARNING: Set up your development environment BEFORE writing code.
A good setup makes debugging much easier. A bad setup causes headaches.
-->

### 11.1 Recommended Toolchain

**IDE:** [TBD - VS Code + PlatformIO recommended]  
**Compiler:** [TBD - depends on MCU: avr-gcc, arm-none-eabi-gcc, etc.]  
**Build system:** [TBD - PlatformIO, Arduino IDE, Makefile]  
**Version control:** Git (already set up for this project)  
**Unit test framework:** [TBD - Unity, GoogleTest]  
**Serial monitor:** PlatformIO Serial Monitor or CoolTerm

### 11.2 Repository Structure for Firmware

```
/firmware
├── /src
│   ├── main.c (or main.cpp)
│   ├── state_machine.c/.h     ← State machine module
│   ├── trigger.c/.h           ← Camera trigger module
│   ├── comm.c/.h              ← UART communication module
│   └── power.c/.h             ← Power management module
│
├── /hal
│   ├── hal_gpio.h             ← HAL interface (platform-agnostic)
│   ├── hal_timer.h
│   ├── hal_uart.h
│   ├── hal_adc.h
│   ├── /[platform]            ← Platform-specific implementation
│   │   ├── hal_gpio.c
│   │   ├── hal_timer.c
│   │   └── ...
│   └── /mock                  ← Mock HAL for unit testing
│       ├── hal_gpio_mock.c
│       └── ...
│
├── /test
│   ├── test_state_machine.c   ← State machine unit tests
│   ├── test_trigger.c         ← Trigger module tests
│   └── test_comm.c            ← Communication tests
│
└── platformio.ini (or CMakeLists.txt)
```

---

## 12. Interface Specifications

### 12.1 Firmware ↔ Electrical Hardware Interface

| Signal | Direction | Firmware Module | Voltage | Timing | Notes |
|:-------|:---------:|:----------------|:--------|:-------|:------|
| TRIG_CAM1 | OUT | trigger.c | [TBD] V | [TBD] µs pulse | Active [high/low] |
| TRIG_CAM2 | OUT | trigger.c | [TBD] V | [TBD] µs pulse | Active [high/low] |
| BTN_TRIGGER | IN | state_machine.c | 3.3/5V | Debounced [TBD] ms | Pull-up, active low |
| BTN_MODE | IN | state_machine.c | 3.3/5V | Debounced [TBD] ms | Pull-up, active low |
| LED_G | OUT | state_machine.c | [TBD] V | PWM or digital | |
| LED_R | OUT | state_machine.c | [TBD] V | PWM or digital | |
| UART_TX | OUT | comm.c | [TBD] V | [TBD] baud | To host |
| UART_RX | IN | comm.c | [TBD] V | [TBD] baud | From host |
| VBAT_SENSE | IN | power.c | 0-[TBD] V | ADC every [TBD] s | Voltage divider |

### 12.2 Firmware ↔ Software Pipeline Interface

| Data | Direction | Format | Transport | Notes |
|:-----|:---------:|:-------|:----------|:------|
| Trigger events | OUT → PC | Text CSV | USB Serial | One line per trigger |
| Status heartbeat | OUT → PC | Text | USB Serial | Periodic |
| Error events | OUT → PC | Text | USB Serial | On occurrence |
| Commands (future) | IN ← PC | Text | USB Serial | Not in V1 |

---

## 13. Open Questions

| ID | Question | Impact | Research Method | Status |
|:---|:---------|:-------|:----------------|:-------|
| Q-FW-001 | What is the exact trigger signal spec for selected camera? | All trigger module design | Camera manual + hardware test | Blocked (ADR-001) |
| Q-FW-002 | Does hardware or software sync achieve REQ-SYNC-001? | Architecture choice | ADR-004 decision | Blocked (ADR-004) |
| Q-FW-003 | What MCU timer resolution is needed? | ADR-003 selection | Calculate from REQ-SYNC-001 | Open |
| Q-FW-004 | Should state machine use ARMED state or direct IDLE→TRIGGERING? | UX design | User preference | Open |
| Q-FW-005 | What burst mode interval is useful for survey transects? | Burst mode design | Field testing | Open |
| Q-FW-006 | Does camera have a "busy/ready" output signal? | Cooldown design | Camera manual | Blocked (ADR-001) |

---

## 14. Next Steps

### Before This Document Can Progress

1. **Complete ADR-003** (Microcontroller Selection) → MCU defines timer and GPIO resources
2. **Complete ADR-004** (Trigger Mechanism) → Defines sync architecture (most critical)
3. **Research camera trigger interface** → Camera manual, hardware hacking forums
4. **Confirm REQ-SYNC-001** (sync accuracy requirement) → Literature review

### Development Tasks (After ADRs Complete)

5. **Set up development environment** → Install VS Code + PlatformIO, set up project
6. **Write HAL skeleton** → Define all HAL headers, empty implementations
7. **Implement state machine** → Write and unit-test before any hardware
8. **Implement trigger module** → Write and test timing logic
9. **Implement UART communication** → Write and test message formatting
10. **Integrate on hardware** → Flash to MCU, test with oscilloscope
11. **Measure sync accuracy** → Use oscilloscope, document results vs REQ-SYNC-001

---

## Revision History

| Version | Date | Author | Changes |
|:--------|:-----|:-------|:--------|
| 0.1 | 2026-02-13 | [Your Name] | Initial template created |
| | | | |
