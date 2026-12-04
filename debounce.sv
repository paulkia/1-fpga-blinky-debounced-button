module debounce #(
    parameter int CLK_HZ      = 100_000_000,
    parameter int DEBOUNCE_MS = 10
)(
    input  logic clk,
    input  logic in,        // already synchronized
    output logic out
);

    // TODO: compute how many clock cycles equal DEBOUNCE_MS
    //       (localparam)

    // TODO: compute counter width with $clog2

    // TODO: declare the counter

    // TODO: always_ff @(posedge clk):
    //   - if 'in' equals the current 'out', what should the counter do?
    //   - if 'in' differs from 'out', what should the counter do?
    //   - when should 'out' actually change?

    // Think about: what happens if the input bounces back before the counter finishes?

endmodule