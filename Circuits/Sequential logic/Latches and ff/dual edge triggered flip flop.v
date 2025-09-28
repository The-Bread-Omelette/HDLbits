module top_module (
    input clk,
    input d,
    output q
);
    
    wire clk_;
    reg q_,q__;
    always @(posedge clk) begin
        q_=d;
    end
    always @(posedge clk_) begin
        q__=d;
    end
    assign clk_=~clk;
    assign q=clk?q_:q__;

endmodule
