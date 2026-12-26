/* topics covered
 set membership 
distributed constraints ,inline constraints
*/
class baseclass ;
	rand int a;
	rand int b;
	rand int c;
	constraint c1 {a inside{1,2,3,4} ;}// set membership
	constraint c2 {b dist{0:=3,1:=7};}// distributed constraints 
endclass
 
module tb_constraint2;
	baseclass x;
	initial begin 
		x=new();
		if(x.randomize() with {c inside{1,2,3};})  begin
			$display("randomization is successfull");
			$display("a=%0d b=%0d c=%0d",x.a,x.b,x.c); end
		else
			$display("randomization failed");
		
	end
endmodule
	
	
