`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.12.2026 11:05:09
// Design Name: 
// Module Name: debounce_circuit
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


module debounce_circuit(clk,rst,button,debounce );
input clk ,rst,button;
output logic debounce;
logic [2:0] count;
logic synch1,synch2;
parameter max_count=5;
always_ff @(posedge clk or negedge rst) begin 
if(!rst) begin 
  synch1<=0;
  synch2<=0;
  end
else begin 
    synch1<=button;
    synch2<=synch1;
    end
 end
 always_ff @(posedge clk or negedge rst) begin 
 if(!rst) begin 
 count<=0;
 debounce<=0; end
 else if(synch2==debounce) begin 
 count<=0; end 
 else if(count==max_count-1) begin
 debounce<=synch2;
 count<=0;
 end
 else
 count<=count+1;
 end   
endmodule  
