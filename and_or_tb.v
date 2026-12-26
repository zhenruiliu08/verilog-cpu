module and_or_tb;
    reg a, b;
    wire and_out, or_out;

    and_gate uut_and (.a(a), .b(b), .out(and_out));
    or_gate  uut_or  (.a(a), .b(b), .out(or_out));

    initial begin
        a = 0; b = 0;  #10;
        a = 0; b = 1;  #10;
        a = 1; b = 0;  #10;
        a = 1; b = 1;  #10;
        $finish;
    end

    initial $monitor("a=%b b=%b  and=%b  or=%b", a, b, and_out, or_out);
endmodule