module top_module (
    input clk,
    input d, 
    input r, 
    output q);
    
    always @(posedge clk) begin q<=(d&(~r));
    end
    

endmodule
