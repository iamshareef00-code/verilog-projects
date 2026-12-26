module D_FLIP_FLOP(D,clk,sync_reset,Q);
input D; // Data input 
input clk; // clock input 
input sync_reset; // synchronous reset 
output reg Q; // output Q 
always @(posedge clk) 
begin
 if(sync_reset==1'b1)
  Q <= 1'b0; 
 else 
  Q <= D; 
end 
endmodule



module fir_weighting(
    input wire a,
    input wire [1:0] b,
    output reg [1:0] result
);

always @(*) begin
	result = a*b;
end

endmodule


module fir_accumulator (
    input wire	[1:0]	in0,
    input wire  [1:0]	in1,
    input wire  [1:0]	in2,
    input wire  [1:0]	in3,

  	output wire			sum_out
);
  wire [3:0] avarege;
  assign avarege  = (in0 + in1 + in2 + in3);
  assign sum_out = avarege >> 3;
  
endmodule




module top (

  input wire signal,
  input wire clk,
  input wire rst,
  output wire fir_output

);

//Internal Wires
 wire w_1;
 wire w_3;
 wire w_4;
 wire [1:0] w_6;
 wire [1:0] w_7;
 wire [1:0] w_8;
 wire [1:0] w_9;

//Instances of Modules
D_FLIP_FLOP blk88_4 (
         .D (signal),
         .clk (clk),
         .sync_reset (rst),
         .Q (w_1)
     );

D_FLIP_FLOP blk88_5 (
         .clk (clk),
         .sync_reset (rst),
         .D (w_3),
         .Q (w_4)
     );

D_FLIP_FLOP blk88_6 (
         .clk (clk),
         .sync_reset (rst),
         .D (w_1),
         .Q (w_3)
     );

fir_weighting blk1910_7 (
         .a (signal),
         .b (2'd1),
         .result (w_6)
     );

fir_weighting blk1910_8 (
         .b (2'd3),
         .a (w_1),
         .result (w_7)
     );

fir_weighting blk1910_9 (
         .b (2'd3),
         .a (w_3),
         .result (w_8)
     );

fir_weighting blk1910_10 (
         .b (2'd1),
         .a (w_4),
         .result (w_9)
     );

fir_accumulator blk1911_13 (
         .sum_out (fir_output),
         .in0 (w_6),
         .in1 (w_7),
         .in2 (w_8),
         .in3 (w_9)
     );


endmodule
