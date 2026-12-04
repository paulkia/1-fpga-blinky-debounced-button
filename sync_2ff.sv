module sync_2ff (
    input  logic clk,
    input  logic async_in,
    output logic sync_out
);

    // TODO: declare the intermediate flip-flop stage(s)

    // TODO: always_ff @(posedge clk): shift async_in through the chain

    // TODO: assign sync_out from the last stage

    // WHY-CHECKPOINT (write your answer here as a comment):
    //   1. Why two flip-flops instead of one?
    //   2. What exactly happens inside the first flop if async_in
    //      changes right at the clock edge (setup/hold violation)?
    //   3. Why does the second flop help even though it can't "fix" the first?

endmodule