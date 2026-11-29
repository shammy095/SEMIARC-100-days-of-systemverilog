`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.11.2026 22:31:27
// Design Name: 
// Module Name: single_port_RAM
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


module single_port_RAM(clk,rst,din,addr,wr_en,dout );
input clk,rst,wr_en;
input [2:0]addr;
input [7:0]din;
output logic [7:0] dout;
logic [7:0]mem[0:15];
always_ff @(posedge clk or negedge rst) begin 
if(!rst) 
dout<=0 ;
else begin
if(wr_en) 
mem[addr]<=din;
else
dout<=mem[addr];
end
end
endmodule
