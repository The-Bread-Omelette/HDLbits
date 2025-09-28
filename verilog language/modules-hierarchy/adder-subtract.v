module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);

    wire [31:0]b1;
    assign b1= b^{32{sub}};
    wire w,z;
    add16 x(a[15:0], b1[15:0], sub, sum[15:0],w);
    add16 y(a[31:16], b1[31:16], w, sum[31:16],z);

endmodule
