module top_module(
    input clk,
    input reset,    // Active-high synchronous reset to 5'h1
    output [4:0] q
); 
    always @(posedge clk) begin
        if(reset) q<=5'h1;
        else begin
            if(q[0]) q<={1'b0,q[4:1]}^5'b10100;
            else q<={1'b0,q[4:1]};
        end
    end

endmodule
