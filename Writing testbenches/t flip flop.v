module top_module ();
    
    reg clk,reset,t;
    wire q;
    
    tff x(clk,reset,t,q);
    
    initial begin
        reset =1'b1;
        clk=0;
        t=1'b0;
        #10;
        reset =1'b1;
        t=1'b1;
        #10;
        reset =1'b0;
        t=1'b1;
        #10;
        reset =1'b0;
        t=1'b1;
        #10;
    end 
    
  
    initial forever #5 clk=~clk;

endmodule
