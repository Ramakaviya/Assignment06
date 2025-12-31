module demux1x2_gate (
    input I,
    input S,
    output Y0, Y1
);

wire Sb;

not (Sb, S);
and (Y0, I, Sb); // S = 0
and (Y1, I, S);  // S = 1

endmodule
