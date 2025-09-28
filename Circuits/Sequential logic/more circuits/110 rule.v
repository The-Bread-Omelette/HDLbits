// please fix thisssssssssssssss


module find(
    input left,
    input centre,
    input right,
    output r);
    
    assign r=left&(centre^right) | (~left)&(centre|right);
    
endmodule

module top_module(
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
); 
    
    wire [511:0] q_;
        
    genvar i;
    generate
        find x(1'b0,q[0], q[1], q_[0]);
        find y(q[510],q[511], 1'b0, q_[511]);
        for(i=1;i<511;i++) begin: gen
            find z(q[i-1],q[i], q[i+1], q_[i]);
        end
    endgenerate
    
    always @(posedge clk) begin
        q<=load?data:q_;
    end

endmodule
