class router_env;
 router_coverage cov; router_scoreboard sb; router_driver drv; router_monitor mon; router_generator gen;
 function new(virtual router_if vif); cov=new; sb=new(cov); drv=new(vif,sb,cov); mon=new(vif,sb,cov); gen=new(drv); endfunction
 task run(int tc); fork mon.run(); join_none drv.reset(); if(tc==0) begin for(int i=1;i<=11;i++) begin $display("TC%0d",i); gen.run(i); repeat(10) @(negedge drv.vif.clock); end end else gen.run(tc); repeat(20) @(negedge drv.vif.clock); cov.report(); sb.report(); endtask
endclass
