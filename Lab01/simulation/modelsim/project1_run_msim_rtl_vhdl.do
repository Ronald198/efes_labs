transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {C:/Users/User/Desktop/Ronald/PoliTO/EFES/Lab01/project1.vhd}

vcom -93 -work work {C:/Users/User/Desktop/Ronald/PoliTO/EFES/Lab01/tb.vhd}

vsim -t 1ps -L altera -L lpm -L sgate -L altera_mf -L altera_lnsim -L cyclonev -L rtl_work -L work -voptargs="+acc"  testbench

add wave *
view structure
view signals
run 100 ns
