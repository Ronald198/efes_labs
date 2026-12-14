set_max_delay -from [get_ports {a}] -to [get_ports {y}] 20
set_max_delay -from [get_ports {b}] -to [get_ports {y}] 20
#create_clock -name clk -period 20 [get_ports {a}]