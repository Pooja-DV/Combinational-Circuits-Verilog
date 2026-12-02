module comp_1bit(a,b,gt,eq,lt);
   input a,b;
   output gt,eq,lt;
   
   and g1(gt,a,~b);
   nor g2(eq,gt,lt);
   and g3(lt,~a,b);

endmodule

