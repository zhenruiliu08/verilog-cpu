module dmux_gate_tb;
    reg a, sel;
    wire out1, out2;

    dmux_gate uut (.a(a), .sel(sel), .out1(out1), .out2(out2));

    initial begin
        a = 0; sel = 0; #10;
        a = 0; sel = 1; #10;
        a = 1; sel = 0; #10;
        a = 1; sel = 1; #10;
        $finish;
    end

    initial $monitor("a=%b, sel=%b, out1=%b, out2=%b", a, sel, out1, out2);
endmodule

