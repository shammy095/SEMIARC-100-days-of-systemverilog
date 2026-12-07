`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07.12.2026 17:49:51
// Design Name: 
// Module Name: struct_student_details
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


module struct_student_details;
typedef struct { int rollno;string name;string grade;} student;
student student1;
initial   begin 
student1.name="shammy";
student1.rollno=95;
student1.grade="o";
end
initial begin 
$display("student1 details:name=%s,rollno=%0d,grade=%s",student1.name,student1.rollno,student1.grade);
end
endmodule
