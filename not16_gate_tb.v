module not16_gate_tb;
    reg [15:0] a;
    wire [15:0] out;

    not16_gate uut (.a(a), .out(out));

    initial begin
        a = 16'hFFFF; #10;
        a = 16'hFFFF; #10;
        a = 16'hAAAA; #10;
        a = 16'h1234; #10;
        $finish;
    end

    initial $monitor("a=%h, out=%h", a, out);
endmodule