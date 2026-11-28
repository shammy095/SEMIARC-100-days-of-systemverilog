`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.11.2026 22:03:50
// Design Name: 
// Module Name: synchronous_fifo_tb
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


module synchronous_fifo_tb;
logic clk,rst, wr_en,rd_en;
logic [7:0]din;
wire [7:0] dout;
wire full,empty;
wire [2:0]count;
synchronous_fifo dut(clk,rst,din,full,empty,count,wr_en,rd_en,dout );
initial clk=0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;wr_en=1;rd_en=0;din=8'd45;#10;
wr_en=1;rd_en=0;din=8'd55;#10;
wr_en=1;rd_en=0;din=8'd35;#10;
wr_en=1;rd_en=0;din=8'd25;#10;
wr_en=1;rd_en=0;din=8'd15;#10;
wr_en=1;rd_en=0;din=8'd45;#10;
wr_en=1;rd_en=0;din=8'd25;#10;
wr_en=1;rd_en=0;din=8'd15;#10;
wr_en =0;rd_en=1;#10;
wr_en =0;rd_en=1;#10;
wr_en =0;rd_en=1;#10;
wr_en =0;rd_en=1;#10;
wr_en =0;rd_en=1;#10;
wr_en =0;rd_en=1;#10;
$finish;
end
endmodule
