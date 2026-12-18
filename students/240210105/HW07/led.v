module led_blink(
    input clk,
    output reg led1,
    output reg led2
);

reg [3:0] cnt1;
reg [4:0] cnt2;

// led1 分频
always @(posedge clk) begin
    if(cnt1 == 4'd9) begin
        cnt1 <= 4'd0;
        led1 <= ~led1;
    end
    else begin
        cnt1 <= cnt1 + 1'd1;
    end
end

// led2 分频，频率更低
always @(posedge clk) begin
    if(cnt2 == 5'd19) begin
        cnt2 <= 5'd0;
        led2 <= ~led2;
    end
    else begin
        cnt2 <= cnt2 + 1'd1;
    end
end

initial begin
    cnt1 = 0;
    cnt2 = 0;
    led1 = 0;
    led2 = 0;
end

endmodule
