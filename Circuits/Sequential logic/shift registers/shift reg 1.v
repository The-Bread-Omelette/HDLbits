module top_module (
    input clk,
    input resetn,   // synchronous reset
    input in,
    output out);
    
    reg q0,q1,q2,q3;
    always @(posedge clk) begin
        if(~resetn) {q0,q1,q2,q3}=4'b0;
        else {q0,q1,q2,q3}={in,q0,q1,q2};
    end
    assign out=q3;

endmodule
