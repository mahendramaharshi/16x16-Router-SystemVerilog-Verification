class router_packet;
 rand bit [3:0] src, dst;
 rand bit payload[];
 rand int unsigned gap;
 constraint c {payload.size() inside {[2:128]}; gap inside {[1:5]};}
endclass
