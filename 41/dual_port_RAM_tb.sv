`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.11.2026 11:16:07
// Design Name: 
// Module Name: dual_port_RAM_tb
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


module dual_port_RAM_tb;
logic clk,rst,wr_en_a,wr_en_b;
logic [2:0]addr_a,addr_b;
logic [15:0] din_a,din_b;
wire [15:0]dout_a,dout_b;
dual_port_RAM dut(clk,rst,din_a,din_b,wr_en_a,wr_en_b,addr_a,addr_b,dout_a,dout_b );
initial clk=0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;addr_a=3'd1;addr_b=3'd2;wr_en_a=1;wr_en_b=1;din_a=16'd10;din_b=16'd15;#10;
addr_a=3'd2;addr_b=3'd1;wr_en_a=0;wr_en_b=0;din_a=16'd10;din_b=16'd15;#10;
$finish;
end
endmodule
