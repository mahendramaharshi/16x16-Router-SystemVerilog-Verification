class router_coverage;
 covergroup cg_routing with function sample(int src,int dst);
  cp_src: coverpoint src {bins ports[]={[0:15]};}
  cp_dst: coverpoint dst {bins ports[]={[0:15]};}
  routes: cross cp_src,cp_dst;
 endgroup
 covergroup cg_arbitration with function sample(int req,int winner);
  cp_req: coverpoint req {bins counts[]={[1:16]};}
  cp_winner: coverpoint winner {bins ports[]={[0:15]};}
  combinations: cross cp_req,cp_winner;
 endgroup
 covergroup cg_packet with function sample(int len,int pattern);
  cp_len: coverpoint len {bins short_pkt={[2:8]}; bins medium={[9:32]}; bins long_pkt={[33:128]};}
  cp_pattern: coverpoint pattern {bins zero={0}; bins ones={1}; bins alternating={2}; bins other={3};}
  combinations: cross cp_len,cp_pattern;
 endgroup
 covergroup cg_busy with function sample(int wait_cycles);
  cp_wait: coverpoint wait_cycles {bins none={0}; bins short_wait={[1:5]}; bins medium={[6:20]}; bins long_wait={[21:100]}; bins extended={[101:2000]};}
 endgroup
 covergroup cg_protocol with function sample(bit frame,bit valid,bit busy,int active);
  cp_frame: coverpoint frame;
  cp_valid: coverpoint valid;
  cp_busy: coverpoint busy;
  cp_parallel: coverpoint active {bins idle={0}; bins counts[]={[1:16]};}
  signals: cross cp_frame,cp_valid,cp_busy;
 endgroup
 covergroup cg_reset with function sample(int phase);
  cp_phase: coverpoint phase {bins idle={0}; bins header={1}; bins waiting={2}; bins payload={3}; bins ending={4};}
 endgroup
 function new(); cg_routing=new; cg_arbitration=new; cg_packet=new; cg_busy=new; cg_protocol=new; cg_reset=new; endfunction
 function void report();
 $display("Coverage routing=%0.2f arbitration=%0.2f packet=%0.2f busy=%0.2f protocol=%0.2f reset=%0.2f",cg_routing.get_inst_coverage(),cg_arbitration.get_inst_coverage(),cg_packet.get_inst_coverage(),cg_busy.get_inst_coverage(),cg_protocol.get_inst_coverage(),cg_reset.get_inst_coverage());
 endfunction
endclass
