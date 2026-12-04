module top (
    input  logic       CLK100MHZ,
    input  logic [3:0] sw,
    input  logic [3:0] btn,
    output logic [3:0] led,
    output logic       led0_r, led0_g, led0_b,
    output logic       led1_r, led1_g, led1_b,
    output logic       led2_r, led2_g, led2_b,
    output logic       led3_r, led3_g, led3_b
);
    // ---------- Part 1: Blinky ----------
    // TODO: declare a free-running counter. How many bits do you need
    //       so that one bit toggles at roughly 1 Hz? (100 MHz clock = 100,000,000 ticks/sec)

    // TODO: always_ff @(posedge CLK100MHZ) block that increments the counter every clock

    // TODO: drive led[0] from the appropriate counter bit (or from a counter compared to a terminal count, your choice)


    // ---------- Part 2: Button path ----------
    // TODO: declare wires: btn0_sync, btn0_clean

    // TODO: instantiate sync_2ff on btn[0]

    // TODO: instantiate debounce on the synchronized signal

    // TODO: drive led[1] from the debounced button (the "clean" signal)
    // TODO: drive led[2] from the synchronized-but-NOT-debounced signal, to compare by eye

    // TODO: tie off unused led0_r through led3_b and the unused led[3] so it isn't left undriven

endmodule