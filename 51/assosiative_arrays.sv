`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 10.12.2026 14:56:31
// Design Name: 
// Module Name: assosiative_arrays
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


module assosiative_arrays;
int marks[string];
string index_first;
string index_last;
string index1;
string index2;
initial begin 
marks["shammy"]=75;
marks["raju"]=100;
marks["vijay"]=94;
index1="shammy";
index2="vijay";
$display("marks of shammy=%0d",marks["shammy"]);
$display("total number of elements =%0d",marks.num());
if(marks.first(index_first)) begin
  $display("first index =%s",index_first); end

if(marks.last(index_last)) begin
  $display("last index =%s",index_last); end

if(marks.next(index1)) begin
$display("next index =%s",index1); end

if(marks.prev(index2)) begin
$display("previous index =%s",index2); end
end  
endmodule
