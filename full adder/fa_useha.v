module fa(a,b,cin,sum,carry);
  input a,b,cin;
  output sum,carry;
   
ha u0(a,b,i1,i2);
ha u1(i1,cin,sum,i3);
or g1(carry,i3,i2);
endmodule
