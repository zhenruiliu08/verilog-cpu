module mux16_gate_tb;
    reg [15:0] a,b;
    reg sel;
    wire [15:0] out;

    mux16_gate uut (.a(a), .b(b), .sel(sel), .out(out));

    initial begin
        a = 16'hFFFF; b = 16'hFFFF; sel = 1; #10;
        a = 16'hFFFF; b = 16'h0000; sel = 1; #10;
        a = 16'hAAAA; b = 16'h5555; sel = 0; #10;
        a = 16'h1234; b = 16'h5678; sel = 0; #10;
        $finish;
    end

    initial $monitor("a=%h, b=%h, sel=%b, out=%h", a, b, sel, out);

endmodule