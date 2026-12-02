module encoder2_1(d1,d0,y);
 input d1,d0;
 output reg y;
always @(*) begin
 if ({d1,d0}==2'b10) y=1;
 else if ({d1,d0}==2'b01) y=0;
 else y=1'bx;
end
endmodule
