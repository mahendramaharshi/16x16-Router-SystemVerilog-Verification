class router_generator;
 router_driver drv;
 function new(router_driver d); drv=d; endfunction
 function router_packet make_pkt(int s,int d,int len=16);
  router_packet p=new; if(!p.randomize() with {src==s; dst==d; payload.size()==len;}) $fatal(1,"Randomization failed"); return p;
 endfunction
 task batch(int n,bit conflict);
  for(int i=0;i<n;i++) begin
   automatic int k=i; automatic int d=conflict?7:i;
   fork drv.send(make_pkt(k,d,32)); join_none
  end
  wait fork;
 endtask
 task run(int tc);
  router_packet p;
  case(tc)
   1: drv.send(make_pkt(0,5));
   2: for(int d=0;d<16;d++) drv.send(make_pkt(0,d));
   3: for(int s=0;s<16;s++) drv.send(make_pkt(s,3));
   4: for(int s=0;s<16;s++) for(int d=0;d<16;d++) drv.send(make_pkt(s,d));
   5: for(int n=2;n<=16;n++) batch(n,1);
   6: fork drv.send(make_pkt(0,7,128)); begin repeat(20) @(negedge drv.vif.clock); drv.send(make_pkt(1,7)); end join
   7: for(int n=2;n<=128;n*=2) begin for(int pat=0;pat<4;pat++) begin p=make_pkt(0,2,n); foreach(p.payload[i]) case(pat) 0:p.payload[i]=0; 1:p.payload[i]=1; 2:p.payload[i]=i%2; default:; endcase drv.send(p); end end
   8: batch(16,0);
   9: begin
    fork drv.send(make_pkt(0,4,128)); begin repeat(20) @(negedge drv.vif.clock); end join_any
    disable fork; drv.reset(); drv.send(make_pkt(0,4));
   end
   10: repeat(20) begin p=make_pkt(0,5); p.gap=1; drv.send(p); end
   11: repeat(50) begin for(int i=0;i<16;i++) begin automatic int k=i; fork drv.send(make_pkt(k,$urandom_range(15),$urandom_range(128,2))); join_none end wait fork; end
   default: $fatal(1,"Unknown test %0d",tc);
  endcase
 endtask
endclass
