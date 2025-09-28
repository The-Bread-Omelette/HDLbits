module top_module (
    input [3:0] SW,
    input [3:0] KEY,
    output [3:0] LEDR
); 
    wire clk,e,l,w;
    assign {w,l,e,clk}=KEY;
    genvar i;
    generate 
        
        MUXDFF x(clk,w,SW[3],e,l,LEDR[3]);
        for(i=0;i<3;i++) begin:gen
            
            MUXDFF x(clk,LEDR[i+1],SW[i],e,l,LEDR[i]);
        end
        
    endgenerate

endmodule

module MUXDFF (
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
