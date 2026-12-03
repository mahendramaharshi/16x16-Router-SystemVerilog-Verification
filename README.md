# 16x16 Router SystemVerilog Verification
Non-UVM class-based verification of supplied RTL.

Run from repository root: `bash sim/run.sh 0` (VCS) or `vsim -c -do sim/run.do` (Questa). TC=0 runs all tests; 1–11 selects a test in VCS.

Status: starter implementation, not compiled or simulated. No measured coverage or pass claims. See docs for limitations. RTL uses internal tri-state nets and separate reset/clock processes; simulator and synthesis compatibility require review.
