module top_module (
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);
    
    reg [31:0] out_;
    reg [31:0] in_;
    
    always @(posedge clk) begin
        
        if (reset) out_=0;
        else begin
            
            out_=out_|(in_&(~in));
            
        end
        
            in_=in;
        
    end
    assign out=out_;

endmodule
