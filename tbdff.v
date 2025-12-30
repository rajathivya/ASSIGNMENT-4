module tb_d_ff;
reg d, clk, rst;
wire q;
d_ff_async DUT(.d(d),.clk(clk),.rst(rst),.q(q));
initial begin
  clk = 0; rst = 1; d = 0;
  #10 rst = 0;
  #10 d = 0;
  #10 d = 1;
  #10 d = 0;
  #10 d = 1;
  #20 $stop;
end
always #5 clk = ~clk;
endmodule
