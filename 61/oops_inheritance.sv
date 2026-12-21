//topics covered
// inheritance 
// overiding
// super keyword

class person;
	string  name;
	function void display();
		$display("name=%s",name);
	endfunction
endclass

class student extends person; // single inheritance
	int id;
	function void display();// overriding occurs because we used same name in base class too
		super.display(); // super keyword
		$display("id=%0d",id);
	endfunction
endclass

module tb_inheritance;
	student s1;
	initial begin
		s1=new();
		s1.name="shammy";
		s1.id=95;
		s1.display();
	end
endmodule
	