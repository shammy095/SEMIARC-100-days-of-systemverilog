interface my_intf(input logic clk);
logic rst,req,grant;
clocking cb @(posedge clk); 
output req;
input grant;
endclocking
modport du_test(input rst,input req,input clk,output grant);
modport tb(clocking cb ,output rst);
endinterface 


module design1 (my_intf.du_test intf);
always @(posedge intf.clk)
if(intf.rst)
 intf.grant<=0;
else if(intf.req)
 intf.grant<=1;
else 
 intf.grant<=0;
endmodule

module tb(my_intf.tb intf);

initial begin 
 intf.rst =1;
 repeat(2) @(intf.cb);
 intf.rst=0;
 @(intf.cb); // wait for next clock event (posedge)
 intf.cb.req<=1;//Because we want to drive the signal using the clocking block's output timing
 repeat(5) @(intf.cb);
 intf.cb.req<=0;
 repeat(2) @(intf.cb);
 $finish;
end
endmodule

module top2;
logic clk;
my_intf intf(clk);

initial clk =0;
always #5 clk=~clk;

design1 d1(intf);
tb      d2(intf);

endmodule



