module top_module ( input clk, input d, output q );
    
    wire x,y;
    
    my_dff a(clk,d,x);
    my_dff b(clk,x,y);
    my_dff c(clk,y,q);

endmodule

