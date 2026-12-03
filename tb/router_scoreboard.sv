class router_scoreboard;
 router_packet expected[16][$];
 router_coverage cov;
 int passed, failed, aborted;
 function new(router_coverage c); cov=c; endfunction
 function void expect_packet(router_packet p); expected[p.dst].push_back(p); endfunction
 function void reset(); foreach(expected[i]) begin aborted+=expected[i].size(); expected[i].delete(); end endfunction
 function void check(int dst, logic bits_q[$]);
  int match_idx=-1; bit same; int pattern; bit all0,all1,alt;
  foreach(expected[dst][i]) begin
   same=(expected[dst][i].payload.size()==bits_q.size());
   if(same) foreach(bits_q[j]) if(bits_q[j] !== expected[dst][i].payload[j]) same=0;
   if(same && match_idx==-1) match_idx=i;
  end
  if(match_idx<0) begin failed++; $error("Unexpected/corrupt packet dst=%0d length=%0d",dst,bits_q.size()); end
  else begin
   cov.cg_routing.sample(expected[dst][match_idx].src,dst);
   all0=1; all1=1; alt=1;
   foreach(bits_q[j]) begin all0 &= bits_q[j]==0; all1 &= bits_q[j]==1; if(j>0) alt &= bits_q[j]!=bits_q[j-1]; end
   pattern=all0?0:all1?1:alt?2:3;
   cov.cg_packet.sample(bits_q.size(),pattern);
   expected[dst].delete(match_idx); passed++;
  end
 endfunction
 function void report();
  foreach(expected[i]) failed+=expected[i].size();
  $display("PASS=%0d FAIL=%0d ABORT=%0d",passed,failed,aborted);
  if(failed) $fatal(1,"Scoreboard failed");
 endfunction
endclass
