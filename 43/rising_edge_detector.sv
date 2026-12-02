`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 22:22:54
// Design Name: 
// Module Name: rising_edge_detector
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module rising_edge_detector(clk,rst,din,edge_detector);
input clk,rst,din;
output logic edge_detector;
logic prev_output;
always_ff @(posedge clk or negedge rst) begin 
if(!rst) begin 
 prev_output<=0;
 edge_detector<=0; end
else begin
 edge_detector<=din&~prev_output;
 prev_output<=din;
 end
end
endmodule
