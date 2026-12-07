`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 18:24:03
// Design Name: 
// Module Name: union_student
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


module union_student;
union  {int rollno; bit [7:0]data;} student;
initial begin 
student.rollno =95;
$display("data=%0d;rollno=%0d",student.data,student.rollno);
end
endmodule
