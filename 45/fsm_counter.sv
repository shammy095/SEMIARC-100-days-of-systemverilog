`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 11:25:01
// Design Name: 
// Module Name: fsm_counter
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
module fsm_counter(clk,rst,load,load_data,up,down,data_out );
input clk,rst,load,up,down;
input [3:0]load_data;
output logic [3:0] data_out;
typedef enum logic [1:0]{IDLE,UP,DOWN,LOAD}state_fsm;
state_fsm state,next_state;
always_ff @(posedge clk or negedge rst) begin 
if(!rst)
state <=IDLE;
else
state<=next_state;
end

always_comb begin 
next_state=IDLE;
case(state)
IDLE: begin 
     if(load)
     next_state=LOAD;
     else if(up)
     next_state=UP;
     else if(down)
     next_state=DOWN; end
UP:next_state=IDLE; 
DOWN:next_state=IDLE;
LOAD:next_state=IDLE;
default:next_state=IDLE;
endcase
end    

always_ff @(posedge clk or negedge rst)begin 
if(!rst) begin
data_out<=0; end
else begin 
case(state)
UP:data_out<=data_out+1;
DOWN:data_out<=data_out-1;
LOAD:data_out<=load_data;
default:data_out<=data_out;
endcase
end
end
endmodule
