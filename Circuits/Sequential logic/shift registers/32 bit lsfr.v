module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 32'3h1
    output [31:0] q
); 
 
    always @(posedge clk) begin
        if(reset) q<=32'h1;
        else begin
            if(q[0]) q<={1'b0,q[31:1]}^{1'b1,{9{1'b0}},1'b1,{19{1'b0}},2'b11};
            else q<={1'b0,q[31:1]};
        end
    end

endmodule
