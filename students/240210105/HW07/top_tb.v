module tb;
wire clk;
wire led1, led2;

clk_gen u_clk (.clk(clk));
led_blink u_led (.clk(clk), .led1(led1), .led2(led2));

initial begin
    $dumpfile("wave.vcd");
    $dumpvars;
    #500 $finish;
end

endmodule
