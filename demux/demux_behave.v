module demux1x4(i,e,s1,s0,d3,d2,d1,d0);
input i,e,s1,s0;
output reg d3,d2,d1,d0;

always @(*) begin
   if ({e,s1,s0}==3'b100) {d3,d2,d1,d0}={3'b000,i};
  else if ({e,s1,s0}==3'b101) {d3,d2,d1,d0}={2'b00,i,1'b0};
  else if ({e,s1,s0}==3'b110) {d3,d2,d1,d0}={1'b0,i,2'b00};
  else if ({e,s1,s0}==3'b111) {d3,d2,d1,d0}={i,3'b000};
  else {d3,d2,d1,d0}=4'b0000;
end

endmodule
 
