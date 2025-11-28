# =====================================================
# Constraints - I2C DRIVER
# 100 MHz clock
# =====================================================

# Clock principal
create_clock -name clock -period 10 [get_ports clock]

# Incerteza do clock (jitter + skew)
set_clock_uncertainty 0.2 [get_clocks clock]

# Atrasos de entrada e saída (ajustar conforme seu ambiente)
set_input_delay 2.0 -clock clock [get_ports {reset enable data_p[*]}]
set_output_delay 2.0 -clock clock [get_ports {scl busy sda}]

# Carregamento típico nas saídas
set_load 0.05 [get_ports {scl busy sda}]

# Slew nas entradas
set_input_transition 0.1 [get_ports {reset enable data_p[*]}]
