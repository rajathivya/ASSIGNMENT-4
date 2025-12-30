module tb_jk_ff;
reg j, k, clk, rst;
wire q;
jk_ff_async DUT(.j(j),.k(k),.clk(clk), .rst(rst),.q(q));
initial begin
 clk = 0;
 rst = 1; j = 0; k = 0;
 #10 rst = 0;
 #10 j = 1; k = 0;
 #10 j = 0; k = 1;
 #10 j = 0; k = 0;
 #10 j = 1; k = 1;
 #20 $stop;
end
always #5 clk = ~clk;
endmodule
