`timescale 1ns/1ps
module router_tb_top;
 import router_pkg::*;
 bit clock=0; always #5 clock=~clock;
 router_if vif(clock);
 router dut(.clock(clock),.reset_n(vif.reset_n),.din(vif.din),.frame_n(vif.frame_n),.valid_n(vif.valid_n),.dout(vif.dout),.busy_n(vif.busy_n),.frameo_n(vif.frameo_n),.valido_n(vif.valido_n));
 router_assertions checks(vif);
 initial begin router_test t=new(vif); t.run(); $finish; end
 initial begin #100000000; $fatal(1,"Global timeout"); end
endmodule
