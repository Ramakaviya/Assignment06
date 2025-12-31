module mux4x1_gate (
    input I0, I1, I2, I3,
    input S0, S1,
    output Y
);

wire S0b, S1b;
wire w0, w1, w2, w3;

not (S0b, S0);
not (S1b, S1);

and (w0, I0, S1b, S0b); // 00
and (w1, I1, S1b, S0);  // 01
and (w2, I2, S1,  S0b); // 10
and (w3, I3, S1,  S0);  // 11

or (Y, w0, w1, w2, w3);

endmodule
