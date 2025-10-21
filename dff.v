// D Flip-Flop module
`timescale 1ns/1ps

module dff(
  input clk,
  input reset,
  input d,
  output reg q,
  output q_bar
);

  // Q_bar is the inverse of Q
  assign q_bar = ~q;

  // Positive edge triggered D flip-flop with async reset
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset Q to 0
    else
      q <= d;  // Store D input
  end

endmodule