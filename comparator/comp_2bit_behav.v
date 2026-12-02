module comp_2bit(a,b,gt,eq,lt);
  input [1:0]a,b;
  output reg gt,eq,lt;
  
  always @(*) begin
   if (a>b) {gt,eq,lt}= 3'b100;
	else if (a==b) {gt,eq,lt}= 3'b010;
	else if (a<b) {gt,eq,lt}= 3'b001;
	else {gt,eq,lt}= 3'bxxx;
	
  end
endmodule
