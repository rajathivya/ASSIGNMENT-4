module tb_t_ff_async;
reg t, clk, rst;
wire q;
t_ff_async uut(.t(t),.clk(clk),.rst(rst),.q(q));

always #5 clk = ~clk;
initial begin
 clk = 0; rst = 1; t = 0;
 #10 rst = 0;
 #10 t = 1;
 #10 t = 1;
 #10 t = 0;
 #10 t = 1;

 #20 $stop;
end

endmodule
