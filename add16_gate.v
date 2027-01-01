module add16_gate(
    input wire [15:0] a,
    input wire [15:0] b,
    output wire [15:0] out
);

    wire carry0, carry1, carry2, carry3, carry4, carry5, carry6, carry7, carry8, carry9, carry10, carry11, carry12, carry13, carry14, dummy;

    halfadder_gate ha1 (.a(a[0]), .b(b[0]), .sum(out[0]), .carry(carry0));
    fulladder_gate fa1 (.a(a[1]), .b(b[1]), .c(carry0), .sum(out[1]), .carry(carry1));
    fulladder_gate fa2 (.a(a[2]), .b(b[2]), .c(carry1), .sum(out[2]), .carry(carry2));
    fulladder_gate fa3 (.a(a[3]), .b(b[3]), .c(carry2), .sum(out[3]), .carry(carry3));
    fulladder_gate fa4 (.a(a[4]), .b(b[4]), .c(carry3), .sum(out[4]), .carry(carry4));
    fulladder_gate fa5 (.a(a[5]), .b(b[5]), .c(carry4), .sum(out[5]), .carry(carry5));
    fulladder_gate fa6 (.a(a[6]), .b(b[6]), .c(carry5), .sum(out[6]), .carry(carry6));
    fulladder_gate fa7 (.a(a[7]), .b(b[7]), .c(carry6), .sum(out[7]), .carry(carry7));
    fulladder_gate fa8 (.a(a[8]), .b(b[8]), .c(carry7), .sum(out[8]), .carry(carry8));
    fulladder_gate fa9 (.a(a[9]), .b(b[9]), .c(carry8), .sum(out[9]), .carry(carry9));
    fulladder_gate fa10 (.a(a[10]), .b(b[10]), .c(carry9), .sum(out[10]), .carry(carry10));
    fulladder_gate fa11 (.a(a[11]), .b(b[11]), .c(carry10), .sum(out[11]), .carry(carry11));
    fulladder_gate fa12 (.a(a[12]), .b(b[12]), .c(carry11), .sum(out[12]), .carry(carry12));
    fulladder_gate fa13 (.a(a[13]), .b(b[13]), .c(carry12), .sum(out[13]), .carry(carry13));
    fulladder_gate fa14 (.a(a[14]), .b(b[14]), .c(carry13), .sum(out[14]), .carry(carry14));
    fulladder_gate fa15 (.a(a[15]), .b(b[15]), .c(carry14), .sum(out[15]), .carry(dummy));

    endmodule

