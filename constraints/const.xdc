## Clock signal (100 MHz)
set_property -dict { PACKAGE_PIN W5 IOSTANDARD LVCMOS33 } [get_ports {CLK_A}]
create_clock -add -name sys_clk_pin -period 10.00 -waveform {0 5} [get_ports {CLK_A}]

## Switches (ползваме два ключа)
# SW0 -> избор на режим: ръчен (0) / автоматичен (1)
set_property -dict { PACKAGE_PIN V17 IOSTANDARD LVCMOS33 } [get_ports {CLK_S}]

# SW1 -> асинхронно нулиране CLR
set_property -dict { PACKAGE_PIN U1 IOSTANDARD LVCMOS33 } [get_ports {CLR}]

## Button (ръчен такт)
# BTN_UP (U18) -> CLK_MAN
set_property -dict { PACKAGE_PIN U18 IOSTANDARD LVCMOS33 } [get_ports {CLK_MAN}]

## LEDs - наблюдение на състоянието Q(0..7)
## (по същия начин както в брояча на Джонсън)
set_property -dict { PACKAGE_PIN U16 IOSTANDARD LVCMOS33 } [get_ports {Q[0]}]
set_property -dict { PACKAGE_PIN E19 IOSTANDARD LVCMOS33 } [get_ports {Q[1]}]
set_property -dict { PACKAGE_PIN U19 IOSTANDARD LVCMOS33 } [get_ports {Q[2]}]
set_property -dict { PACKAGE_PIN V19 IOSTANDARD LVCMOS33 } [get_ports {Q[3]}]
set_property -dict { PACKAGE_PIN W18 IOSTANDARD LVCMOS33 } [get_ports {Q[4]}]
set_property -dict { PACKAGE_PIN U15 IOSTANDARD LVCMOS33 } [get_ports {Q[5]}]
set_property -dict { PACKAGE_PIN U14 IOSTANDARD LVCMOS33 } [get_ports {Q[6]}]
set_property -dict { PACKAGE_PIN V14 IOSTANDARD LVCMOS33 } [get_ports {Q[7]}]


## Pmod Header JB - изходът Y към JB1
# JB1 (A14) -> псевдослучайния изход Y към осцилоскоп / външен модул
set_property -dict { PACKAGE_PIN A14 IOSTANDARD LVCMOS33 } [get_ports {Y}]

## Global configuration options
set_property CONFIG_VOLTAGE 3.3 [current_design]
set_property CFGBVS VCCO [current_design]

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 33 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]
