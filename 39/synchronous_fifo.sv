`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 28.11.2026 21:37:28
// Design Name: 
// Module Name: synchronous_fifo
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


module synchronous_fifo(clk,rst,din,full,empty,count,wr_en,rd_en,dout );
input clk,rst, wr_en,rd_en;
input [7:0]din;
output logic [7:0] dout;
output logic full,empty;
output logic [2:0]count;
logic [7:0]mem[0:3];
logic [1:0]wr_ptr,rd_ptr;
assign full=(count==4);
assign empty=(count==0);
always_ff @(posedge clk or negedge rst) begin
if(!rst) begin 
dout<=0;
wr_ptr<=0;
rd_ptr<=0;
count<=0;
end
else begin
if(wr_en && !full) begin 
mem[wr_ptr]<=din;
wr_ptr<=wr_ptr+1; end
if(rd_en && !empty) begin 
dout<=mem[rd_ptr];
rd_ptr<=rd_ptr+1;
end
if((wr_en && !full) && !(rd_en && !empty))
count<=count+1;
if((rd_en && !empty) && !(wr_en && !full))
count<=count-1;
end
end
endmodule
