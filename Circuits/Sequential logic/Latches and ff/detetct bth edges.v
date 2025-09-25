module top_module (
    input clk,
    input [7:0] in,
    output [7:0] anyedge
);
    
    wire[7:0] in_;
    initial in_=0;
    always @(posedge clk) begin
      
        anyedge=in_^in;
        in_=in;
        
    end

endmodule
