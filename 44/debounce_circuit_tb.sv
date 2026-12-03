`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 11:21:30
// Design Name: 
// Module Name: debounce_circuit_tb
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


module debounce_circuit_tb;
logic clk ,rst,button;
wire debounce;
debounce_circuit dut(clk,rst,button,debounce );
initial clk=0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;button=1;#100;
$finish;
end
endmodule
