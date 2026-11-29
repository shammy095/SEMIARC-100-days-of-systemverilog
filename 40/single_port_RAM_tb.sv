`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.11.2026 22:38:49
// Design Name: 
// Module Name: single_port_RAM_tb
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


module single_port_RAM_tb;
logic clk,rst,wr_en;
logic [2:0]addr;
logic [7:0]din;
wire [7:0] dout;
single_port_RAM dut(clk,rst,din,addr,wr_en,dout );
initial clk=0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;addr=3'd5;wr_en=1;din=8'd35;#10;
addr=3'd4;wr_en=1;din=8'd45;#10;
addr=3'd7;wr_en=1;din=8'd25;#10;
addr=3'd6;wr_en=1;din=8'd05;#10;
addr=3'd5;wr_en=0;din=8'd35;#10;
addr=3'd6;wr_en=0;din=8'd35;#10;
addr=3'd1;wr_en=0;din=8'd35;#10;
$finish;
end
endmodule
