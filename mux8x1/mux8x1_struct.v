module mux8x1(i,s,y);
   input [7:0]i;
   input [2:0]s;
   output y;

   mux4x1 u0(i[0],i[1],i[2],i[3],s[0],s[1],n1);
   mux4x1 u1(i[4],i[5],i[6],i[7],s[0],s[1],n2);
   assign y = s[2] ? n2 : n1;
endmodule
