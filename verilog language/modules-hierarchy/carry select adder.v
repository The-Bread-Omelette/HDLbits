module top_module(
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    
    wire x,y,z;
    wire [15:0]sum1, sum2;
    add16 l(a[15:0], b[15:0], 1'b0, sum[15:0],x);
    add16 m(a[31:16], b[31:16], 1'b0, sum1[15:0],y);
    add16 n(a[31:16], b[31:16], 1'b1, sum2[15:0],z);
    
    always @(*) begin
        if(~x)
            sum[31:16]=sum1[15:0];
        if(x)
            sum[31:16]=sum2[15:0];
    end
        

endmodule
