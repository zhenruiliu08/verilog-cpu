module not_gate_tb;
    reg a;
    wire out;

    not_gate uut (
        .a(a),
        .out(out)
    );

    initial begin
        a = 0;  #10;
        a = 1;  #10;
        $finish;
    end

    initial $monitor("a=%b  out=%b", a, out);
endmodule