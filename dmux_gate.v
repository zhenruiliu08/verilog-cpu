module dmux_gate(
    input wire a,
    input wire sel,
    output wire out1,
    output wire out2
);
    assign out1 = sel ? 0 : a;
    assign out2 = sel ? a : 0;
endmodule