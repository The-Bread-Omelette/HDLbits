module BCDAdd (
    input clk,
    input en,
    input reset,        
    output [3:0] q);
    
     always @(posedge clk) begin
        if (reset)
            q<=4'd0;
         else if(en) begin
             if (q==4'd9)
                q<=4'd0;
            else
                q<=q+1'b1;
         end
    end

endmodule

module top_module (
    input clk,
    input reset,   // Synchronous active-high reset
    output [3:1] ena,
    output [15:0] q);
    
    wire en2,en3,en4;
    assign ena={en4,en3,en2};
    
    BCDAdd x(clk,1'b1,reset,q[3:0]);
    BCDAdd y(clk,en2,reset,q[7:4]);
    BCDAdd z(clk,en3,reset,q[11:8]);
    BCDAdd w(clk,en4,reset,q[15:12]);
    
    always @(posedge clk) begin
        if(reset) {en2,en2,en4}=3'b0;
        else begin
            en2=q[3:0]==4'd8;
            en3=q[7:0]=={4'd9,4'd8};
            en4=q[11:0]=={4'd9,4'd9,4'd8};
        end
        
    end

endmodule
