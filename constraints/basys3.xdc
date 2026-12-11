## Clock (100 MHz)
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports clk]

## Buttons / switches
set_property PACKAGE_PIN U18 [get_ports reset]
set_property IOSTANDARD LVCMOS33 [get_ports reset]
set_property PACKAGE_PIN V17 [get_ports unit_select]
set_property IOSTANDARD LVCMOS33 [get_ports unit_select]

## XADC auxiliary channel 6 (JXADC header)
set_property PACKAGE_PIN J3 [get_ports vauxp6]
set_property IOSTANDARD LVCMOS33 [get_ports vauxp6]
set_property PACKAGE_PIN K3 [get_ports vauxn6]
set_property IOSTANDARD LVCMOS33 [get_ports vauxn6]

## Seven-segment display anodes
set_property PACKAGE_PIN U2 [get_ports {an[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[0]}]
set_property PACKAGE_PIN U4 [get_ports {an[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[1]}]
set_property PACKAGE_PIN V4 [get_ports {an[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[2]}]
set_property PACKAGE_PIN W4 [get_ports {an[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {an[3]}]

## Seven-segment display segments
set_property PACKAGE_PIN W7 [get_ports {seg[0]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[0]}]
set_property PACKAGE_PIN W6 [get_ports {seg[1]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[1]}]
set_property PACKAGE_PIN U8 [get_ports {seg[2]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[2]}]
set_property PACKAGE_PIN V8 [get_ports {seg[3]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[3]}]
set_property PACKAGE_PIN U5 [get_ports {seg[4]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[4]}]
set_property PACKAGE_PIN V5 [get_ports {seg[5]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[5]}]
set_property PACKAGE_PIN U7 [get_ports {seg[6]}]
set_property IOSTANDARD LVCMOS33 [get_ports {seg[6]}]

## External peripherals (Pmod JA)
set_property PACKAGE_PIN J1 [get_ports led_r]
set_property IOSTANDARD LVCMOS33 [get_ports led_r]
set_property PACKAGE_PIN L2 [get_ports led_g]
set_property IOSTANDARD LVCMOS33 [get_ports led_g]
set_property PACKAGE_PIN J2 [get_ports led_b]
set_property IOSTANDARD LVCMOS33 [get_ports led_b]
set_property PACKAGE_PIN G2 [get_ports buzzer]
set_property IOSTANDARD LVCMOS33 [get_ports buzzer]
set_property PACKAGE_PIN H1 [get_ports alarm_led]
set_property IOSTANDARD LVCMOS33 [get_ports alarm_led]
set_property PACKAGE_PIN K2 [get_ports servo_pin]
set_property IOSTANDARD LVCMOS33 [get_ports servo_pin]
set_property PACKAGE_PIN H2 [get_ports fan_pin]
set_property IOSTANDARD LVCMOS33 [get_ports fan_pin]
