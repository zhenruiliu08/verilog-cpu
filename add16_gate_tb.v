module add16_gate_tb;
    reg [15:0] a,b;
    wire [15:0] out;

    add16_gate uut (.a(a), .b(b), .out(out));

    initial begin
        a = 16'h0000; b = 16'h0000; #10;
        a = 16'hFFFF; b = 16'h0001; #10;
        a = 16'h00FF; b = 16'h0001; #10;
        a = 16'h0FFF; b = 16'h0001; #10;
        a = 16'h1234; b = 16'h5678; #10;
        a = 16'hAAAA; b = 16'h5555; #10;
        a = 16'h48AB; b = 16'h195C; #10;
        a = 16'h5C2A; b = 16'h93BF; #10;
        $finish;
    end

    initial $monitor("a=%h, b=%h, out=%h", a, b, out);
endmodule