module tb_sr_ff_async;
reg s, r, clk, rst;
wire q;
sr_ff_async uut(.s(s),.r(r),.clk(clk),.rst(rst),.q(q));
always #5 clk = ~clk;

initial begin
 clk = 0; rst = 1; s = 0; r = 0;
 #10 rst = 0;
 #10 s = 1; r = 0;
 #10 s = 0; r = 1;
 #10 s = 0; r = 0;
 #10 s = 1; r = 1;
 
  #20 $stop;
end
endmodule
