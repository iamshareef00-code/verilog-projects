// Counts continuously when 'enable' is high.
// Synchronously holds at 0 when 'enable' is low.
module pwm_counter (
    input wire clk,
    input wire enable, // Active-high enable
    output reg [7:0] count
);

    always @(posedge clk) begin
        if (!enable) begin
            count <= 0;
        end 
        else begin
            count <= count + 1;
        end
    end

endmodule


// Purely combinational logic for generating the PWM pulse.
module pwm_pulse_generator (
    input wire [7:0] count,
    input wire enable,
    input wire [7:0] duty_cycle,
    output wire pwm_signal
);

    // The output is the result of the comparison, gated by the enable signal.
    assign pwm_signal = enable & (count < duty_cycle);

endmodule


module top (

  input wire enable,
  input wire [7:0] duty_cycle,
  input wire clk,
  output wire pwm_signal

);

//Internal Wires
 wire [7:0] w_1;

//Instances of Modules
pwm_counter blk1860_8 (
         .enable (enable),
         .clk (clk),
         .count (w_1)
     );

pwm_pulse_generator blk1861_9 (
         .enable (enable),
         .duty_cycle (duty_cycle [7:0]),
         .pwm_signal (pwm_signal),
         .count (w_1)
     );


endmodule
