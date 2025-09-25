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
    input [99:0] a, b,
    input cin,
    output cout,
    output [99:0] sum );
    
    wire [99:0] w;
    genvar i;
    generate 
        
        fadd x(a[0],b[0],cin,w[0],sum[0]);
        for(i=1;i<100;i++) begin :gen
            fadd y(a[i],b[i],w[i-1],w[i],sum[i]); 
        end
        assign cout= w[99];
        
    endgenerate

endmodule
