module top_module(
    input [399:0] a, b,
    input cin,
    output cout,
    output [399:0] sum 
);
    
    // Wire array for the carry signals between BCD adders.
    wire [100:0] carry;
    
    // Assign the module's carry-in to the first carry wire.
    assign carry[0] = cin;
    
    // Use a generate block to create a repetitive adder chain.
    genvar i;
    generate for (i = 0; i < 100; i = i + 1) begin : gen_bcd_adders
        // Each iteration instantiates one bcd_fadd module.
        bcd_fadd adder (
            .a(a[4*i + 3 : 4*i]), 
            .b(b[4*i + 3 : 4*i]), 
            .cin(carry[i]), 
            .cout(carry[i+1]), 
            .sum(sum[4*i + 3 : 4*i])
        );
    end
    endgenerate // It's good practice to add an 'endgenerate'
    
    // The module's cout is the final carry-out from the last adder.
    assign cout = carry[100];

endmodule