`default_nettype none

module tt_um_quaarrd_counter (
    input  wire [7:0] ui_in,
    output wire [7:0] uo_out,
    input  wire [7:0] uio_in,
    output wire [7:0] uio_out,
    output wire [7:0] uio_oe,
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
  reg [3:0] count;
  wire en = ui_in[0];
  wire wrap = (count == 4'd15) & en;

  always @(posedge clk) begin
    if (!rst_n) count <= 4'd0;
    else if (en) count <= count + 4'd1;
  end

  assign uo_out  = {3'b000, wrap, count};
  assign uio_out = 8'b0;
  assign uio_oe  = 8'b0;
  wire _unused = &{ena, ui_in[7:1], uio_in, 1'b0};
endmodule
