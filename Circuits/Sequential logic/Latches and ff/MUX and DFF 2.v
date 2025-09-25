module top_module (
    input clk,
    input w, R, E, L,
    output Q
);
    wire x;
    
    
    always @(posedge clk) begin
        x=E?w:Q;
        Q<=L?R:x;
    end

endmodule
