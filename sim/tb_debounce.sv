`timescale 1ns/1ps

module tb_debounce;

    // TODO: declare clk, raw_in, sync_in, clean_out

    // TODO: generate a 100 MHz clock (what half-period in ns?)

    // TODO: instantiate sync_2ff and debounce (DUT)
    //       Tip: override DEBOUNCE_MS to something small (e.g. 1) so the sim finishes quickly

    // TODO: write a task, e.g. bounce_press(), that:
    //   - toggles raw_in randomly a handful of times with short random delays
    //     (microsecond scale), then settles at 1
    // TODO: write a matching bounce_release()

    // TODO: initial block:
    //   - init signals
    //   - wait a bit
    //   - call bounce_press, wait longer than the debounce time
    //   - call bounce_release, wait again
    //   - $finish

    // TODO: add $dumpfile / $dumpvars so you can view waveforms

    // TODO (stretch): add an assertion or $error check that clean_out never
    //                 glitches (toggles more than once per press)

endmodule