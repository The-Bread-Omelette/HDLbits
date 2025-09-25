module top_module (
    input clk,
    input reset,            // Synchronous reset
    input [7:0] d,
    output [7:0] q
);
    
    
    always @ (negedge clk) begin
        if(reset)
            q=8'h34;
        else
        for(int i=0;i<8;i++) q[i]=d[i];
    end

endmodule

