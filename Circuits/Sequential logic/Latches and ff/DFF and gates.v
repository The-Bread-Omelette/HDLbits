module top_module (
    input clk,
    input x,
    output z
); 
    initial q=0;
    wire[2:0] q, r,s;
    
    assign s[0]=x^q[0];
    assign s[1]=x&r[1];
    assign s[2]=x|r[2];
    assign r=~q;
    
    always @(posedge clk) begin
        q[0]<=s[0];
        q[1]<=s[1];
        q[2]<=s[2];
    end
    assign z=~(|q);

endmodule
