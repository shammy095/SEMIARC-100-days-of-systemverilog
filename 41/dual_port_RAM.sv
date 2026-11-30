`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 30.11.2026 10:59:52
// Design Name: 
// Module Name: dual_port_RAM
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


module dual_port_RAM(clk,rst,din_a,din_b,wr_en_a,wr_en_b,addr_a,addr_b,dout_a,dout_b );
input clk,rst,wr_en_a,wr_en_b;
input [2:0]addr_a,addr_b;
input [15:0] din_a,din_b;
output logic [15:0]dout_a,dout_b;
logic [15:0]mem[0:7];
always_ff @(posedge clk or negedge rst)begin 
if(!rst) begin 
dout_a<=0;
dout_b<=0;end
else begin 
if(wr_en_a)
mem[addr_a]<=din_a;
else 
dout_a<=mem[addr_a]; 
if(wr_en_b)
mem[addr_b]<=din_b;
else
dout_b<=mem[addr_b]; 
end
end
endmodule
