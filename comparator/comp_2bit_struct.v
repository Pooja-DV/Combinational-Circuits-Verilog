module comp_2bit(a,b,gt,eq,lt);
  input [1:0]a,b;
  output gt,eq,lt;

  comp_1bit u0(a[1],b[1],n1,n2,n3);
  comp_1bit u1(a[0],b[0],n4,n5,n6);
  and g1(n7,n2,n4);
  or g2(gt,n1,n7);
  and g3(eq,n2,n5);
  and g4(n8,n2,n6);
  or g5(lt,n3,n8);

endmodule
