module fulladder_gate(
    input wire a,
    input wire b,
    input wire c,
    output wire sum,
    output wire carry
);

    wire sum1, carry1, carry2;

    halfadder_gate ha1 (.a(a), .b(b), .sum(sum1), .carry(carry1));
    halfadder_gate ha2 (.a(sum1), .b(c), .sum(sum), .carry(carry2));
    or_gate or1 (.a(carry1), .b(carry2), .out(carry));

endmodule