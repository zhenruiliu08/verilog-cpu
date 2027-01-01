module fulladder_gate_tb;
    reg a,b,c;
    wire sum, carry;

    fulladder_gate uut (.a(a), .b(b), .c(c), .sum(sum), .carry(carry));

    initial begin
        a = 0; b = 0; c = 0; #10;
        a = 0; b = 0; c = 1; #10;
        a = 0; b = 1; c = 0; #10;
        a = 0; b = 1; c = 1; #10;
        a = 1; b = 0; c = 0; #10;
        a = 1; b = 0; c = 1; #10;
        a = 1; b = 1; c = 0; #10;
        a = 1; b = 1; c = 1; #10;
        $finish;
    end

    initial $monitor("a=%b, b=%b, c=%b, sum=%b, carry=%b", a, b, c, sum, carry);

endmodule

    