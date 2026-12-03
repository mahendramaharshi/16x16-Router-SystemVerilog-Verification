class router_driver;
 virtual router_if vif; router_scoreboard sb; router_coverage cov;
 int phase[16]; int target[16];
 function new(virtual router_if v,router_scoreboard s,router_coverage c); vif=v; sb=s; cov=c; endfunction
 task reset(); int ph=0; foreach(phase[i]) if(phase[i]>ph) ph=phase[i]; cov.cg_reset.sample(ph);
  @(negedge vif.clock); vif.reset_n=0; vif.frame_n='1; vif.valid_n='1; vif.din=0; sb.reset();
  repeat(4) @(negedge vif.clock); vif.reset_n=1; repeat(4) @(negedge vif.clock);
  foreach(phase[i]) phase[i]=0;
 endtask
 task send(router_packet p);
  int s=p.src; int waits=0; int req=0;
  @(negedge vif.clock); phase[s]=1; target[s]=p.dst; sb.expect_packet(p);
  vif.frame_n[s]=0; vif.valid_n[s]=1;
  for(int i=0;i<4;i++) begin vif.din[s]=p.dst[i]; @(negedge vif.clock); end
  vif.din[s]=1; @(negedge vif.clock);
  repeat(3) @(negedge vif.clock);
  phase[s]=2;
  while(vif.busy_n[s]!==1) begin waits++; if(waits>2000) $fatal(1,"Grant timeout src=%0d",s); @(negedge vif.clock); end
  foreach(phase[i]) if(phase[i]!=0 && target[i]==p.dst) req++;
  cov.cg_arbitration.sample(req,s); cov.cg_busy.sample(waits); phase[s]=3;
  foreach(p.payload[i]) begin
   vif.din[s]=p.payload[i]; vif.valid_n[s]=0;
   if(i==p.payload.size()-1) begin vif.frame_n[s]=1; phase[s]=4; end
   @(negedge vif.clock);
  end
  vif.valid_n[s]=1; phase[s]=0; repeat(p.gap) @(negedge vif.clock);
 endtask
endclass
