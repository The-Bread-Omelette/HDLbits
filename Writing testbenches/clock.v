module top_module ( );

    reg clk;
    dut x(clk);
    initial begin
        clk=1'b0;
        forever #5 clk=~clk;
    end
        
endmodule
