module fa(a,b,cin,sum,carry);
  input a,b,cin;
  output sum,carry;
   
  xor g1(sum,a,b,cin);
  and g2(n1,a,b);
  and g3(n2,b,cin);
  and g4(n3,cin,a);
  or g5(carry,n1,n2,n3);
endmodule
