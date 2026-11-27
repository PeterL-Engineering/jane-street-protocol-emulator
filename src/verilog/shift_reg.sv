`default_nettype none

module shift_reg #(
        parameter int unsigned DATA_WIDTH = 8,
        parameter int unsigned COUNT_WIDTH = $clog2(DATA_WIDTH + 1)
) (
        input   logic                           clk,
        input   logic                           rst_n,

        input   logic                           shift_en_i,
        input   logic                           load_en_i,
        input   logic                           clear_i,
        input   logic                           dir_i,
        input   logic [COUNT_WIDTH-1:0]         threshold_i,

        input   logic                           serial_i,
        input   logic [DATA_WIDTH-1:0]          parallel_i,

        output  logic                           serial_o,
        output  logic [DATA_WIDTH-1:0]          parallel_o,
        output  logic [COUNT_WIDTH-1:0]         count_o,
        output  logic                           thresh_hit_o
);

endmodule : shift_reg

`default_nettype wire
