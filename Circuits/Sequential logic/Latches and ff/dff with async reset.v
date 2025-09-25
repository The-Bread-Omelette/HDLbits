module top_module (
    input clk,
    input areset,          
    input [7:0] d,
    output [7:0] q
);
    
    
    always @ (posedge clk or posedge areset) begin
        if(areset) begin q=0; end
        else  begin for(int i=0;i<8;i++) q[i]=d[i]; end
    end

endmodule


