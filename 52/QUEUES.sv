module queues;
int q1[$];
initial begin 
 q1.push_back(10);
 q1.push_back(20);
 q1.push_back(30);
 q1.push_front(5);
$display("size =%0d , q1=%p",q1.size(),q1);
 q1.insert(0,1);
$display("after insert q1=%p",q1);
 q1.pop_back();
 q1.pop_front();
$display("after pop  q1=%p",q1);
 q1.delete(1);
$display("after delete q1=%p",q1);
 q1.delete();
$display("after delete  all q1=%p",q1);
end
endmodule
