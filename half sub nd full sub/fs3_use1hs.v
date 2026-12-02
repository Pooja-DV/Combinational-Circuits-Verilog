module fs_3bit(a,b,bi,d,bo);
  input [2:0]a,b;
  input bi;
  output [2:0]d;
  output bo;
  
  full_sub u0(a[0],b[0],bi,d[0],n1);
  full_sub u1(a[1],b[1],n1,d[1],n2);
  full_sub u2(a[2],b[2],n2,d[2],bo);
endmodule
