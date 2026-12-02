module full_sub(a,b,bin,diff,borrow);
   input a,b,bin;
   output diff,borrow;
    
   half_sub u0(a,b,i1,i2);
   half_sub u1(i1,bin,diff,i3);
   or g1(borrow,i3,i2);
endmodule
