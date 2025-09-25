module top_module(
    input clk,
    input load,
    input [255:0] data,
    output [255:0] q
); 
    reg [255:0] s;
    reg [255:0] n;
    integer i,j,k;

    always @(*) begin
        for(i=0;i<256;i=i+1) begin
            integer cnt;
            cnt=0;
            for(j=-1;j<=1;j=j+1) begin
                for(k=-1;k<=1;k=k+1) begin
                    if(!(j==0 && k==0)) begin
                        cnt = cnt + s[((i/16+j+16)%16)*16 + ((i%16+k+16)%16)];
                    end
                end
            end
            if(cnt==3) n[i]=1;
            else if(cnt==2) n[i]=s[i];
            else n[i]=0;
        end
    end

    always @(posedge clk) begin
        if(load) s <= data;
        else s <= n;
    end

    assign q = s;
endmodule
