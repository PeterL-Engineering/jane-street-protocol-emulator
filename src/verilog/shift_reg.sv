`default_nettype none

module shift_reg #(
        parameter int unsigned DATA_WIDTH   = 8,        // must be > 1
        parameter int unsigned COUNT_WIDTH  = $clog2(DATA_WIDTH + 1),
        parameter int unsigned COUNT_RESET  = 0         // ISR: 0, OSR: DATA_WIDTH
) (
        input   logic                           clk,
        input   logic                           rst_n,

        input   logic                           shift_en_i,
        input   logic                           load_en_i,
        input   logic                           clear_i,
        input   logic                           dir_i,  // shift right: 0, shift left: 1
        input   logic [COUNT_WIDTH-1:0]         threshold_i,

        input   logic                           serial_i,
        input   logic [DATA_WIDTH-1:0]          parallel_i,

        output  logic                           serial_o,
        output  logic [DATA_WIDTH-1:0]          parallel_o,
        output  logic [COUNT_WIDTH-1:0]         count_o,
        output  logic                           thresh_hit_o
);

// ------------------------------------------------------------------
// Signal Declaration
// ------------------------------------------------------------------

        logic [DATA_WIDTH-1:0]  data_q;
        logic [COUNT_WIDTH-1:0] count_q;

// ------------------------------------------------------------------
// Data Register
// ------------------------------------------------------------------

        always_ff @(posedge clk or negedge rst_n) begin : data_reg
                if (!rst_n) begin
                        data_q <= '0;
                end else if (load_en_i) begin
                        data_q <= parallel_i;
                end else if (shift_en_i) begin
                        if (dir_i) begin
                                data_q <= {data_q[DATA_WIDTH-2:0], serial_i};
                        end else begin
                                data_q <= {serial_i, data_q[DATA_WIDTH-1:1]};
                        end
                end
        end

// ------------------------------------------------------------------
// Bit Counter
// ------------------------------------------------------------------

        always_ff @(posedge clk or negedge rst_n) begin : bit_counter
                if (!rst_n) begin
                        count_q <= COUNT_WIDTH'(COUNT_RESET);
                end else if (load_en_i) begin
                        count_q <= '0;
                end else if (clear_i) begin
                        count_q <= '0;
                end else if (shift_en_i &&
                             (count_q < COUNT_WIDTH'(DATA_WIDTH))) begin
                        count_q <= count_q + 1'b1;
                end
        end

// ------------------------------------------------------------------
// Output Assignment
// ------------------------------------------------------------------

        assign parallel_o   = data_q;
        assign serial_o     = dir_i ? data_q[DATA_WIDTH-1] : data_q[0];
        assign count_o      = count_q;
        assign thresh_hit_o = (count_q >= threshold_i);

endmodule : shift_reg

`default_nettype wire
