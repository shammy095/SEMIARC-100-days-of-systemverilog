`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05.12.2026 11:11:31
// Design Name: 
// Module Name: typedef_enum_example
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


module typedef_enum_example;
typedef enum logic[1:0]{STOP,START,PROCESS,END}example;
example current_state,next_state;
initial begin 
current_state=STOP;
next_state=END;
$display("current_state-%s",current_state.name());
$display("next_state-%b",next_state);
$finish;
end
endmodule
