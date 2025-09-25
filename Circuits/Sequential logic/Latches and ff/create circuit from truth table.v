module top_module (
    input clk,
    input j,
    input k,
    output Q); 

    wire x,y,z;
    always@(posedge clk) begin
       
        x=j&(~Q);
        y=Q&(~k);
        Q=x|y;//dff part
    end
    
endmodule
