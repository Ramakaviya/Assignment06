
module demux1x4_gate (
    input I,
    input S0, S1,
    output Y0, Y1, Y2, Y3
);

wire S0b, S1b;

not (S0b, S0);
not (S1b, S1);

and (Y0, I, S1b, S0b); // 00
and (Y1, I, S1b, S0);  // 01
and (Y2, I, S1,  S0b); // 10
and (Y3, I, S1,  S0);  // 11

endmodule