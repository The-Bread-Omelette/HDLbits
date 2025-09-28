module top_module (
	input [2:0] SW,      // R
	input [1:0] KEY,     // L and clk
	output [2:0] LEDR);  // Q
    
    wire L,CLK,r0,r1,r2;
    reg q0,q1,q2;
    assign L=KEY[1];
    assign CLK=KEY[0];
    
    assign {r0,r1,r2}=SW;
    assign LEDR = {q2,q1,q0};
    
    always @(posedge CLK) begin
       
        {q2,q1,q0}<=L?SW:{q1^q2,q0,q2};
        
    end
    


endmodule
