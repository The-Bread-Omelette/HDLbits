module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    
    wire [7:0]x,y,z;
    
    my_dff8 a(clk,d,x);
    my_dff8 b(clk,x,y);
    my_dff8 c(clk,y,z);
    
    always @(*) begin
        if(sel==3) q=z;
        if(sel==2) q=y;
        if(sel==1) q=x;
        if(sel==0) q=d;
    end
        

endmodule