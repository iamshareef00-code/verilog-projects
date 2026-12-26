`timescale 1ns / 1ps
module testbench(); 
  
  localparam CLK_PERIOD = 37;
  localparam BAUD_RATE = 115200;
  localparam BIT_PERIOD = 1_000_000_000 / BAUD_RATE;
  

reg clk = 0;
reg reset = 0;
reg [7:0] tx_data = 0;
reg tx_data_valid = 0;
wire tx_data_ready;
wire tx_pin;

  reg [7:0] expected_byte;
  reg [7:0] received_byte;
  reg 		byte_received_flag;
  integer error_count = 0;
  
  always #(CLK_PERIOD / 2) clk = ~clk;


 top ai45( .clk(clk), .reset(reset), .tx_data(tx_data), .tx_data_valid(tx_data_valid), .tx_data_ready(tx_data_ready), .tx_pin(tx_pin)); 

  always@(negedge tx_pin) begin
    #(BIT_PERIOD / 2);

    for (integer i = 0; i < 8; i = i +1) begin
      
      #(BIT_PERIOD);
      received_byte[i] = tx_pin;
    end
    
    #(BIT_PERIOD);
    byte_received_flag = 1'b1;
  end
    

initial begin 
  
  $display("--------------------------------------------");
  $display("starting SELF-CHECKING simulation..");
  $display("--------------------------------------------");
  
  reset = 1'b1;
  byte_received_flag = 1'b0;
  
  repeat (5) @(posedge clk);
  reset = 1'b0;
  
  
  expected_byte = 8'hA4;
  $display("\nTEST 1: Sending byte 0x%h ('A')...", expected_byte);
  wait (tx_data_ready);
  @(posedge clk);
  tx_data <= expected_byte;
  tx_data_valid <= 1'b1;
  @(posedge clk);
  tx_data_valid <= 1'b0;
  
  wait (byte_received_flag);
  $display("Monitor received byte 0x%h", received_byte);
  
  if (received_byte === expected_byte) begin
    $display("-> RESEULT: [PASSED]");
  end else begin
    $display("-> RESEULT: [FAILED] - Expected: 0x%h, Received: 0x%h", expected_byte, received_byte);
    error_count = error_count + 1;
  end
  
  byte_received_flag = 1'b0;
  
  
  expected_byte = 8'hAA;
  $display("\nTEST 2: Sending byte 0x%h ('A')...", expected_byte);
  wait (tx_data_ready);
  @(posedge clk);
  tx_data <= expected_byte;
  tx_data_valid <= 1'b1;
  @(posedge clk);
  tx_data_valid <= 1'b0;
  
  wait (byte_received_flag);
  $display("Monitor received byte 0x%h", received_byte);
  
  if (received_byte === expected_byte) begin
    $display("-> RESEULT: [PASSED]");
  end else begin
    $display("-> RESEULT: [FAILED] - Expected: 0x%h, Received: 0x%h", expected_byte, received_byte);
    error_count = error_count + 1;
  end
  
  byte_received_flag = 1'b0;
  
  $display("--------------------------------------------");
  if (error_count == 0) begin
    $display("FINAL VERDICT: All tests passed!");
  end else begin
    $display("FINAL VERDICT: %0d test(s) failed.", error_count);
  end
  
  $display("--------------------------------------------");

  $finish; 

end 



initial begin 

	$dumpfile("testbench.vcd");

	$dumpvars(0,testbench);

end 



endmodule 