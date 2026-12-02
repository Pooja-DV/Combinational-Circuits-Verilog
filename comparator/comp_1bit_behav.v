 module comp_1bit(a,b,gt,eq,lt);
   input a,b;
   output reg gt,eq,lt;
   
   always @(*) begin
    if (a>b) {gt,eq,lt}= 3'b100;
	else if (a==b) {gt,eq,lt}= 3'b010;
	else if (a<b) {gt,eq,lt}= 3'b001;
	else {gt,eq,lt}= 3'bxxx;

   end 
endmodule
