module router_assertions(router_if vif);
 for(genvar i=0;i<16;i++) begin
  assert property (@(posedge vif.clock) disable iff(!vif.reset_n) (vif.valido_n[i]===0) |-> !$isunknown(vif.dout[i])) else $error("Unknown valid output %0d",i);
 end
endmodule
