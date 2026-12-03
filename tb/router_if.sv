interface router_if(input logic clock);
 logic reset_n=1;
 logic [15:0] din=0, frame_n='1, valid_n='1;
 wire [15:0] dout, busy_n, frameo_n, valido_n;
endinterface
