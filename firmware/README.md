# Firmware Directory

**Status:** Awaiting Component Selection  
**Phase:** 0 - Project Definition

---

## Purpose

This directory will contain embedded firmware for the camera trigger controller once the following decisions are made:

### Required Decisions (Trade Studies)
- [ ] Microcontroller selection (Arduino, ESP32, Raspberry Pi Pico, etc.)
- [ ] Trigger mechanism (IR, wired, wireless)
- [ ] Sync timing requirements
- [ ] Status indicator approach (LEDs, display, audio)

---

## Future Structure

Once components are selected, this directory will contain:

```
/firmware
├── /src              # Source code
├── /include          # Header files  
├── /lib              # External libraries
├── platformio.ini    # Build configuration (if using PlatformIO)
└── README.md         # Build and flash instructions
```

---

## Next Steps

1. Complete camera synchronization trade study
2. Select microcontroller platform
3. Research trigger protocols (Sony IR, Canon, etc.)
4. Define firmware architecture
5. Implement and test on breadboard before housing integration

---

**Do not write firmware until:**
- Hardware architecture is defined
- Component selections are documented
- Interface requirements are specified
- Timing requirements are validated through testing
