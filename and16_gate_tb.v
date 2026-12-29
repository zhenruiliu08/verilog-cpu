module and16_gate_tb;
    reg [15:0] a, b;
    wire [15:0] out;

    and16_gate uut (.a(a), .b(b), .out(out));

    initial begin
        $monitor("t=%0t a=%h b=%h out=%h", $time, a, b, out);

        a = 16'hFFFF; b = 16'hFFFF; #10;
        a = 16'hFFFF; b = 16'h0000; #10;
        a = 16'hAAAA; b = 16'h5555; #10;
        a = 16'h1234; b = 16'h5678; #10;

        $finish;
    end
endmodule