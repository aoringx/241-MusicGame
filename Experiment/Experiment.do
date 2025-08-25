vlib work

vlog scoreconverter.v

vsim scoreconverter

log -r {/*}

add wave {/*}


force {iclock} 0 0ns, 1 {10ns} -r 20ns
force {ireset} 1
run 20ns

force {ireset} 0
force {iscore} 10'b0000011111
run 1ms




