module alu_gate_rand_tb;
    reg [15:0] x, y;
    reg zx, nx, zy, ny, f, no;
    wire [15:0] out;
    wire zr, ng;

    reg [15:0] expected;
    integer i, j, errors;

    alu_gate uut (.x(x), .y(y), .zx(zx), .nx(nx), .zy(zy), .ny(ny), .f(f), .no(no), .out(out), .zr(zr), .ng(ng));

    initial begin
        errors = 0;
        for (i = 0; i < 18; i = i + 1) begin
            repeat (200) begin
                x = $random;
                y = $random;
                case (i)
                    0:  begin zx=1; nx=0; zy=1; ny=0; f=1; no=0; expected = 0; end
                    1:  begin zx=1; nx=1; zy=1; ny=1; f=1; no=1; expected = 1; end
                    2:  begin zx=1; nx=1; zy=1; ny=0; f=1; no=0; expected = 16'hFFFF; end
                    3:  begin zx=0; nx=0; zy=1; ny=1; f=0; no=0; expected = x; end
                    4:  begin zx=1; nx=1; zy=0; ny=0; f=0; no=0; expected = y; end
                    5:  begin zx=0; nx=0; zy=1; ny=1; f=0; no=1; expected = ~x; end
                    6:  begin zx=1; nx=1; zy=0; ny=0; f=0; no=1; expected = ~y; end
                    7:  begin zx=0; nx=0; zy=1; ny=1; f=1; no=1; expected = -x; end
                    8:  begin zx=1; nx=1; zy=0; ny=0; f=1; no=1; expected = -y; end
                    9:  begin zx=0; nx=1; zy=1; ny=1; f=1; no=1; expected = x + 1; end
                    10: begin zx=1; nx=1; zy=0; ny=1; f=1; no=1; expected = y + 1; end
                    11: begin zx=0; nx=0; zy=1; ny=1; f=1; no=0; expected = x - 1; end
                    12: begin zx=1; nx=1; zy=0; ny=0; f=1; no=0; expected = y - 1; end
                    13: begin zx=0; nx=0; zy=0; ny=0; f=1; no=0; expected = x + y; end
                    14: begin zx=0; nx=1; zy=0; ny=0; f=1; no=1; expected = x - y; end
                    15: begin zx=0; nx=0; zy=0; ny=1; f=1; no=1; expected = y - x; end
                    16: begin zx=0; nx=0; zy=0; ny=0; f=0; no=0; expected = x & y; end
                    17: begin zx=0; nx=1; zy=0; ny=1; f=0; no=1; expected = x | y; end
                endcase
                #10;
                if (out !== expected || zr !== (expected == 0) || ng !== expected[15]) begin
                    errors = errors + 1;
                    $display("MISMATCH fn=%0d x=%h y=%h out=%h expected=%h", i, x, y, out, expected);
                end
            end
        end
        $display("DONE: %0d checks, %0d errors", 18*200, errors);
        $finish;
    end
endmodule