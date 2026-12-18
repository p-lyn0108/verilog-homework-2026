module clk_gen(zkb, zq, clk);
    input [7:0] zkb;
    input [7:0] zq;
    output reg clk;

    initial
    begin
        clk = 1'b0;
        forever
        begin
            if(zkb < zq)
            begin
                # zkb
                clk = 1'b1;

                # (zq - zkb)
                clk = 1'b0;
            end
            else
            begin
                clk = 1'b0;
            end
        end
    end
endmodule
