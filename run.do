#compile DUT
vlog  apb_testing_slave.sv

#compile testbench
vlog -cover bcestf +acc -f tb.f

vsim -coverage -voptargs="+cover=bcestf +acc" top

coverage save -onexit coverage.ucdb

# Add waves
# add wave -position insertpoint sim:/top/DUT/*
# add wave -position insertpoint sim:/top/apb/*
add wave -position insertpoint sim:/top/apb/PCLK
add wave -position insertpoint sim:/top/apb/PRESETn
add wave -position insertpoint sim:/top/apb/PSEL
add wave -position insertpoint sim:/top/apb/PADDR
add wave -position insertpoint sim:/top/apb/PENABLE
add wave -position insertpoint sim:/top/apb/PWRITE
add wave -position insertpoint sim:/top/apb/PWDATA
add wave -position insertpoint sim:/top/apb/PRDATA
add wave -position insertpoint sim:/top/apb/PREADY
add wave -position insertpoint sim:/top/apb/PSLVERR

run -all