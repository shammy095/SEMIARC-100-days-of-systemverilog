`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 01.12.2026 13:50:14
// Design Name: 
// Module Name: ROM_tb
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


module ROM_tb;
logic [2:0] data_addr;
wire  [7:0] data_out;
integer i;
ROM dut(data_addr,data_out);
initial begin 
for(i=0;i<=8;i=i+1) begin 
data_addr=i;#10; end
$finish;
end
endmodule
