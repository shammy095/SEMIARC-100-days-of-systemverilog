`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 02.12.2026 22:23:36
// Design Name: 
// Module Name: rising_edge_detector_tb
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


module rising_edge_detector_tb;
logic clk,rst,din;
wire edge_detector;
rising_edge_detector dut(clk,rst,din,edge_detector);
initial clk=0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;din=1;#10;
din=1;#10;
din=0;#10;
din=1;#10;
din=0;#10;
din=1;#10;
$finish;
end
endmodule
