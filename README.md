# Temperature-Dependent Security System (Basys 3 FPGA, VHDL)

An autonomous protection system written entirely in VHDL for the Digilent **Basys 3 (Artix-7)** board. It reads ambient temperature from a TMP36 sensor through the on-chip **XADC**, shows it on the 4-digit seven-segment display, and reacts to overheating by opening a servo-driven ventilation hatch, switching on a cooling fan, and raising an audio-visual alarm.

> EEE 102 – Introduction to Digital Circuit Design, Bilkent University (Fall 2025)
> 🎥 **Demo:** https://youtu.be/612Q1HmldwI · short clip: [docs/demo_clip.mp4](docs/demo_clip.mp4)

![Hardware setup](docs/images/hardware_setup.jpg)

## Features
- **Analog front end:** TMP36 → JXADC (VAUX6) → 12-bit XADC samples, averaged over 4 readings
- **Display:** temperature in °C or °F (slide switch), time-multiplexed on the seven-segment display
- **Cooling actuators:** SG90 servo opens a vent (smooth ramped PWM, 50 Hz), 5 V DC fan driven through a BC547 transistor
- **Alarm:** blinking alarm LED + buzzer tone while overheated; RGB LED shows system state
- **Hysteresis:** separate turn-on / turn-off thresholds stop the servo and fan from chattering around the set point

| State | Condition (in code) | Servo | Fan | Alarm |
|---|---|---|---|---|
| Standby | below threshold | 0° (closed) | Off | Off |
| Active | ≥ 28 °C | 90° (open) | On until < 26 °C | On until < 27 °C |

## Architecture

| Module | Role |
|---|---|
| `digital_thermometer_top` | Top level, wires all submodules together |
| `clock_divider` | 100 MHz → 1 kHz (buzzer tone) and 2 Hz (blink) |
| `xadc_wrapper` | Instantiates the XADC Wizard IP (`xadc_wiz_0`), reads VAUX6 through DRP |
| `temp_converter` | ADC → °C / °F, averaging, display stabilisation, hysteresis logic |
| `display_mux` / `seven_segment_driver` | Digit multiplexing and BCD → segment decoding |
| `rgb_led_controller` | Status colour on the RGB LED |
| `alarm_controller` | Blinking LED and buzzer gating |
| `servo_controller` | 50 Hz PWM with gradual pulse-width ramping |

![Module hierarchy](docs/images/module_hierarchy.png)
![RTL schematic](docs/images/rtl_schematic.png)

## Hardware
Basys 3 · TMP36 · SG90 servo · 5 V DC fan + BC547 NPN · RGB LED · active buzzer · 330 Ω / 1 kΩ resistors · breadboard

<img src="docs/images/wiring_top_view.jpg" width="380">

## Pin map (Basys 3)
| Signal | Pin | Location |
|---|---|---|
| `reset` / `unit_select` | U18 / V17 | Centre button / SW15 |
| `vauxp6` / `vauxn6` | J3 / K3 | JXADC header (TMP36) |
| `led_r` / `led_g` / `led_b` | J1 / L2 / J2 | Pmod JA |
| `buzzer` / `alarm_led` | G2 / H1 | Pmod JA |
| `servo_pin` / `fan_pin` | K2 / H2 | Pmod JA |

## Building
1. Create a Vivado project for **xc7a35tcpg236-1** and add the files in `src/`.
2. Generate the **XADC Wizard** IP named `xadc_wiz_0` (DRP interface, continuous mode, single channel VAUX6). See `docs/images/xadc_wizard_config.png`.
3. Add the Basys 3 constraints file (`constraints/basys3.xdc`), then synthesise, implement and program.

## Results

<table>
  <tr><th>Standby (&lt; threshold) – red LED, vent closed</th><th>Active (≥ 28 °C) – green LED, vent open, fan on</th></tr>
  <tr>
    <td><img src="docs/images/standby_mode.jpg" width="100%"></td>
    <td><img src="docs/images/active_mode.jpg" width="100%"></td>
  </tr>
</table>
