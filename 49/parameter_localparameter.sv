`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08.12.2026 23:35:38
// Design Name: 
// Module Name: parameter_localparameter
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


module parameter_localparameter #(parameter width=4 );
logic [width-1:0] count;
localparam max_count=(2**width)-1;
initial begin 
count=0;
$display("width=%0d max_count=%0d",width,max_count);
end
endmodule
