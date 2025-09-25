module fadd( 
    input a,
    input b,
    input cin,
    output cout,
    output sum);
    
    assign cout= a&b | a&cin | cin&b;
    assign sum= a^b^cin;
    
endmodule

module top_module (
    input [7:0] a,
    input [7:0] b,
    output [7:0] s,
    output overflow
); 
 
    
    wire [7:0] w;
    genvar i;
    generate 
        
        fadd x(a[0],b[0],1'b0,w[0],s[0]);
        for(i=1;i<8;i++) begin :gen
            fadd y(a[i],b[i],w[i-1],w[i],s[i]); 
        end
        assign overflow= (s[7]^a[7])&(s[7]^b[7]);
        
    endgenerate

endmodule
