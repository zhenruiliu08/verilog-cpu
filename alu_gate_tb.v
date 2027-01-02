module alu_gate_tb;
    reg [15:0] x,y;
    reg zx, nx, zy, ny, f, no;
    wire zr, ng;
    wire [15:0] out;

    alu_gate uut (.x(x), .y(y), .zx(zx), .nx(nx), .zy(zy), .ny(ny), .f(f), .no(no), .out(out), .zr(zr), .ng(ng));

    initial begin
        x = 0; y = 16'hFFFF; zx = 1; nx = 0; zy = 1; ny = 0; f = 1; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 1; ny = 0; f = 1; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 1; ny = 1; f = 0; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 0; ny = 0; f = 0; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 1; ny = 1; f = 0; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 0; ny = 0; f = 0; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 0; ny = 0; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 1; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 0; ny = 1; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 1; ny = 1; f = 1; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 1; nx = 1; zy = 0; ny = 0; f = 1; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 0; ny = 0; f = 1; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 1; zy = 0; ny = 0; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 0; ny = 1; f = 1; no = 1; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 0; zy = 0; ny = 0; f = 0; no = 0; #10;
        x = 0; y = 16'hFFFF; zx = 0; nx = 1; zy = 0; ny = 1; f = 0; no = 1; #10;

        x = 16'h0011; y = 16'h0003; zx = 1; nx = 0; zy = 1; ny = 0; f = 1; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 1; ny = 0; f = 1; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 1; ny = 1; f = 0; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 0; ny = 0; f = 0; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 1; ny = 1; f = 0; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 0; ny = 0; f = 0; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 0; ny = 0; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 1; zy = 1; ny = 1; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 0; ny = 1; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 1; ny = 1; f = 1; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 1; nx = 1; zy = 0; ny = 0; f = 1; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 0; ny = 0; f = 1; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 1; zy = 0; ny = 0; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 0; ny = 1; f = 1; no = 1; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 0; zy = 0; ny = 0; f = 0; no = 0; #10;
        x = 16'h0011; y = 16'h0003; zx = 0; nx = 1; zy = 0; ny = 1; f = 0; no = 1; #10;
        $finish;
    end

    initial $monitor("x=%h, y=%h, zx=%b, nx=%b, zy=%b, ny=%b, f=%b, no=%b, out=%h, zr=%b, ng=%b", x, y, zx, nx, zy, ny, f, no, out, zr, ng);

endmodule
    