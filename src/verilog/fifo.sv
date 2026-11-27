`default_nettype none

module fifo #(
        parameter int unsigned DATA_WIDTH  = 8,
        parameter int unsigned DEPTH       = 8,     // power of 2
        parameter int unsigned COUNT_WIDTH = $clog2(DEPTH + 1)
) (
        input   logic                           clk,
        input   logic                           rst_n,

        input   logic                           flush_i,
        input   logic                           push_i,
        input   logic [DATA_WIDTH-1:0]          push_data_i,
        input   logic                           pop_i,

        output  logic [DATA_WIDTH-1:0]          head_o,
        output  logic [COUNT_WIDTH-1:0]         count_o,
        output  logic                           full_o,
        output  logic                           empty_o,
        output  logic                           overflow_o,
        output  logic                           underflow_o
);


// ------------------------------------------------------------------
// Signal Declaration
// ------------------------------------------------------------------

// ------------------------------------------------------------------
// Read Logic
// ------------------------------------------------------------------

// ------------------------------------------------------------------
// Write Logic
// ------------------------------------------------------------------

// ------------------------------------------------------------------
// Output Assignment
// ------------------------------------------------------------------



endmodule : fifo

`default_nettype wire
