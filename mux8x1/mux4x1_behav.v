module mux4x1_behav(i,s,y);
  input [3:0]i;
  input [1:0]s;
  output reg y;
   always @(*) begin
      y=(s==2'b11) ? i[3] : (s==2'b10) ? i[2] : (s==2'b01) ? i[1] : (s==2'b00) ? i[0] : 1'bx;
   end
endmodule

