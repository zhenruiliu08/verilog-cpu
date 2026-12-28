module xor_gate_tb;
    reg a, b;
    wire out;

    xor_gate uut (.a(a), .b(b), .out(out));

    initial begin
        a = 0; b = 0; #10;
        a = 0; b = 1; #10;
        a = 1; b = 0; #10;
        a = 1; b = 1; #10;
        $finish;
    end

    initial $monitor("a=%b, b=%b, out=%b", a, b, out);
endmodule