module top_module (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable
); //

    reg [3:0] cl[2:0] ;
    bcdcount counter0 (clk, reset, c_enable[0], cl[0]);
    bcdcount counter1 (clk, reset, c_enable[1], cl[1]);
    bcdcount counter2 (clk, reset, c_enable[2], cl[2]);
    assign OneHertz=(cl[0]==4'd9) & (cl[1]==4'd9) & (cl[2]==4'd9);
    assign c_enable[0]=1;
    assign c_enable[1]=(cl[0]==4'd9);
    assign c_enable[2]=(cl[0]==4'd9) & (cl[1]==4'd9);

endmodule
