`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 13:49:58
// Design Name: 
// Module Name: ROM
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


module ROM(data_addr,data_out);
input [2:0] data_addr;
output logic [7:0] data_out;
logic [7:0]mem[0:7];
initial begin
$readmemh("data.hex",mem);
end
always_comb begin 
data_out=mem[data_addr];
en
endmodule
