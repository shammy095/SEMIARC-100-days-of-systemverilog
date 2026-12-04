`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 11:25:22
// Design Name: 
// Module Name: fsm_counter_tb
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


module fsm_counter_tb;
logic clk,rst,load,up,down;
logic [3:0]load_data;
wire [3:0] data_out;
fsm_counter dut(clk,rst,load,load_data,up,down,data_out );
initial clk =0;
always #5 clk=~clk;
initial begin 
rst=0;#10;
rst=1;load=1;up=0;down=0;load_data=4'd8;#10;
load=0;up=1;down=0;load_data=4'd8;#50;
load=0;up=0;down=1;load_data=4'd8;#30;
load=1;up=1;down=0;load_data=4'd8;#20;
$finish;
end
endmodule
