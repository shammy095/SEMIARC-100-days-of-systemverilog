// double class limitation in shallow copy

class address;

 	string city;

	function new(string city);
		this.city=city;
	endfunction

endclass

class student;

	int id;
	string name;
	address ad;

	
      function new(int id,string name,address ad);
	this.id=id;
	this.name=name;
	this.ad=ad;
      endfunction

	function display();
		$display("[%s] id=%0d city=%s",name,id,ad.city);
	endfunction

endclass

module tb_shallow2;

	address a1;
	student s1,s2;
	initial begin 
		a1=new("nandyal");
		s1=new(95 ,"shammy",a1);
		$display("s1");
		s1.display();
		s2=new s1;
		s2.name="vamsi";
		s2.ad.city="vijayawada";
		$display("s1");
		s1.display();
		$display("s2");
		s2.display();
	end
endmodule

	
	
	
