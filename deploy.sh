#!/usr/bin/env bash
set -e

REMOTE_DIR="C:/Users/paulk/fpga/1-fpga-blinky-debounced-button"

# 1. Push source files to rainbowbox
ssh rainbowbox "powershell -Command \"New-Item -ItemType Directory -Path '$REMOTE_DIR' -Force | Out-Null\""
scp *.sv *.xdc build.tcl rainbowbox:"$REMOTE_DIR/"

# 2. Run Vivado synthesis and bitstream generation remotely
ssh rainbowbox "powershell -Command \"cd '$REMOTE_DIR'; vivado -mode batch -nojournal -nolog -source build.tcl\""

# 3. Pull the generated bitstream back to your Mac and flash the Arty A7
scp rainbowbox:"$REMOTE_DIR/top.bit" ./top.bit
scp rainbowbox:"$REMOTE_DIR/timing_summary.rpt" ./timing_summary.rpt
scp rainbowbox:"$REMOTE_DIR/utilization.rpt" ./utilization.rpt
scp rainbowbox:"$REMOTE_DIR/post_synth.v" ./post_synth.v

openFPGALoader -b arty_a7_100t ./top.bit
