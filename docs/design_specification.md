# Design specification
16 bit-serial inputs and outputs. Active-low reset, frame, valid and busy. Header: four destination bits LSB first, mandatory 1, three invalid padding cycles. Payload accepted when busy_n=1 and valid_n=0. Last payload bit coincides with frame_n=1. At least one inactive frame cycle between packets.
