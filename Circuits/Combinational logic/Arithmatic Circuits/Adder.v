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
    input [3:0] x,
    input [3:0] y, 
    output [4:0] sum);
    
    wire [3:0] w;
    genvar i;
    generate 
        
        fadd a(y[0],x[0],1'b0,w[0],sum[0]);
        for(i=1;i<4;i++) begin :gen
            fadd b(x[i],y[i],w[i-1],w[i],sum[i]); 
        end
        assign sum[4]= w[3];
        
    endgenerate
endmodule
