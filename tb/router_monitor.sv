class router_monitor;
 virtual router_if vif; router_scoreboard sb; router_coverage cov;
 logic data_q[16][$]; bit active[16];
 function new(virtual router_if v,router_scoreboard s,router_coverage c); vif=v; sb=s; cov=c; endfunction
 task run(); forever begin
  @(posedge vif.clock); #1;
  if(!vif.reset_n) begin foreach(active[i]) begin active[i]=0; data_q[i].delete(); end end
  else begin
   for(int i=0;i<16;i++) begin
    cov.cg_protocol.sample(vif.frame_n[i],vif.valid_n[i],vif.busy_n[i],$countones(~vif.frameo_n));
    if(vif.frameo_n[i]===0) active[i]=1;
    if(vif.valido_n[i]===0) begin active[i]=1; data_q[i].push_back(vif.dout[i]); end
    if(active[i] && vif.frameo_n[i]===1) begin
     if(data_q[i].size()) sb.check(i,data_q[i]);
     data_q[i].delete(); active[i]=0;
    end
   end
  end
 end endtask
endclass
