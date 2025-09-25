module top_module (
    input clk,
    input reset,            // Synchronous reset
    input [7:0] d,
    output [7:0] q
);
    
    
    always @ (posedge clk) begin
        for(int i=0;i<8;i++) q[i]=d[i] &(~ reset);
    end

endmodule
