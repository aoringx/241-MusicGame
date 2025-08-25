vlib work

vlog Experiment.v

vsim score

log -r {/*}

add wave {/*}


force {ireset} 1
force {iclock} 0 0ns, 1 {10ns} -r 20ns
force {igameon} 1
force {igameselect 0}
force {imove} 0 0ns, 1 {20ns} -r 40ns

force {i1distance} 6'b000011
force {i1line} 2'b10
force {i1object} 0
force {ibool} 1
force {iposition} 2'b10
run 40ns

force {ireset} 0
force {gameover} 0
force {iPS2_State} 6'b100000
run 40ns

force {iPS2_State} 6'b000000
run 600us






