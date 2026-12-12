 module static_task_exaple;
      task increment(input int i);	
            i=i+1;
            $display("value of i=%0d",i);
             endtask

  initial begin 
       increment(10);
       increment(12);	
  
     end
endmodule 
// output # value of i=11   value of i=13


module static_example_2;
       int i;
       task increment();
          i=i+1;
          endtask
 
      initial begin 
      i=5;
      increment();
      $display("value of i after frist incement=%0d",i);
      increment();
      $display("value of i after second incement=%0d",i);
      end 
 endmodule

module automatic_task_example;
      
      task automatic increment();
	int i=5;
	i=i+1;
	$display("i=%0d",i);
	endtask

      initial begin 

	increment();
	increment();
	end
endmodule
// output is # i=6 i=6

module pass_by_name_example;
       task add(input int a,b);
	a=a+b;
	$display("a=%0d and b=%0d",a,b);
	endtask

	initial  begin 
	add(.b(10),.a(20));
	end
endmodule   

// output is # a=30 and b=10


module call_by_value_example;
	task add(input int a,b);
	a=a+b;
	$display("a=%0d b=%0d",a,b);
	endtask

	initial begin 
	add(3,25);
	add(10,10);
	end
endmodule
//# a=28 b=25a=20 b=10

module call_by_reference;
	task automatic change(ref  int a);
	a=100;
	$display("value of a in task is %0d",a);
	endtask
	
	initial begin 
	int a=20;
	change(a);
	$display("value of a outside the task=%0d",a);
	end
endmodule
//# value of a in task is 100    value of a outside the task=100


module call_by_non_reference;
	task  change(input int a);
	a=100;
	$display("value of a in task is %0d",a);
	endtask
	
	initial begin 
	int a=20;
	change(a);
	$display("value of a outside the task=%0d",a);
	end
endmodule




	   
