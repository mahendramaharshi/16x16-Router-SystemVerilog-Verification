class router_test;
 router_env env;
 function new(virtual router_if vif); env=new(vif); endfunction
 task run(); int tc=0; void'($value$plusargs("TC=%d",tc)); env.run(tc); endtask
endclass
