interface bus_interface;
logic clk;
logic rst;
logic req;
logic start;
modport master(input clk,input rst,input req,output  start);
modport slave(input clk,input rst,input start,output req);
endinterface


module master(bus_interface.master intf);
 always @(posedge intf.clk or negedge intf.rst) begin 
 if(!intf.rst) 
 intf.start<=0;
 else if (intf.req) 
 intf.start<=1;
 else 
 intf.start<=0;
end
endmodule

module slave(bus_interface.slave intf);
 always @(posedge intf.clk or negedge intf.rst) begin 
 if(!intf.rst)
 intf.req<=0;
else
intf.req<=1;
  end
endmodule

module top;
bus_interface intf();
master m1(intf);
slave s1(intf);
initial intf.clk=0;
always #5 intf.clk=~intf.clk;

initial begin 
intf.rst=0;#10;
intf.rst=1;#30;
$finish;
endendmodule
