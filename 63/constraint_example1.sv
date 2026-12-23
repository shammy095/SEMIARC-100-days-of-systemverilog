// contraints in sv 
class baseclass;
	rand int a;
	rand int b;
	randc int c;
	constraint c1 {a>0 && a<2 ;};
	constraint c2{ b>1 && b<3 ;};
	constraint c3{ c<1000;};
endclass

module tb_constraint1;
	baseclass x;
	initial begin 
		x=new();
		x.c.rand_mode(0); // we are disabling the randomization for c		
		x.randomize();
		$display("a=%0d b=%0d c=%0d",x.a,x.b,x.c);
		x.c1.constraint_mode(0);//disabling the constraint for a
		x.randomize();
		$display("a=%0d b=%0d c=%0d",x.a,x.b,x.c);
	end
endmodule
	
