module fadd( 
    input a,
    input b,
    input cin,
    output cout,
    output sum);
    
    assign cout= a&b | a&cin | cin&b;
    assign sum= a^b^cin;
    
endmodule

module top_module( 
    input [2:0] a, b,
    input cin,
    output [2:0] cout,
    output [2:0] sum );
    wire[2:0] w;
		genvar i;
    generate
        fadd y(a[0],b[0],cin,w[0],sum[0]);
        for(i=1;i<3;i++) begin :gen
            fadd x(a[i],b[i],w[i-1],w[i],sum[i]); 
        end
        assign cout[2:0]= w[2:0];
    endgenerate

endmodule