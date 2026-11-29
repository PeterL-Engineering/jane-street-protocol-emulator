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

        localparam PTR_WIDTH = $clog2(DEPTH);

        logic [DEPTH-1:0]       read_ptr;
        logic [DEPTH-1:0]       write_ptr;

// ------------------------------------------------------------------
// Registers
// ------------------------------------------------------------------

        for (genvar i = 0; i < DEPTH; i++) begin : gen_regs
                register #(
                        .DATA_WIDTH     (DATA_WIDTH)
                ) u_reg (
                        .clk            (clk),
                        .rst_n          (rst_n),
                        .we             (),
                        .data_i         (),
                        .data_o         ()
                );
        end
// ------------------------------------------------------------------
// Push Logic
// ------------------------------------------------------------------

        always_ff @(posedge clk or negedge rst_n) begin
                if (!rst_n) begin
                end else if (!full_o) begin
                        if begin
                        end else if (push_i) begin
                        end
                end
        end

// ------------------------------------------------------------------
// Pop Logic
// ------------------------------------------------------------------

        always_ff @(posedge clk)

// ------------------------------------------------------------------
// Output Assignment
// ------------------------------------------------------------------

        assign head_o           =;
        assign count_o          =;
        assign full_o           =;
        assign empty_o          =;
        assign overflow_o       =;
        assign underflow_o      =;

endmodule : fifo

`default_nettype wire
