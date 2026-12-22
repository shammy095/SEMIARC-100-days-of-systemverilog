/*topics covered
 radndomization()
rand ,randc,pre_randmomize() and post_randomize() */
class baseclass;
	rand int a;
	randc int b;
	int c ;
	function void pre_randomize();
		$display("before randmization"); 
	endfunction
	function  void post_randomize();
		$display("after randomization");
	endfunction
endclass

module tb_rand1;
	baseclass x;
	initial begin 
		x=new();
		if(x.randomize()) begin 
			$display("randomization successfull");
			$display("a=%0d b=%0d",x.a,x.b);  end
		else begin
			$display("randomization is unsuccessfull"); end
	end
endmodule