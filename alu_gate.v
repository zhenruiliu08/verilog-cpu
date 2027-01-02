module alu_gate(
    input wire [15:0] x,
    input wire [15:0] y,
    input wire zx,
    input wire nx,
    input wire zy,
    input wire ny,
    input wire f,
    input wire no,
    output wire [15:0] out,
    output wire zr,
    output wire ng
);

    wire [15:0] x1, ngx, x2, y1, ngy, y2, xy1, xy2, xy3, ngxy3;
    wire [7:0] loin, hiin;
    wire lo, hi, any;

    mux16_gate mu1 (.a(x), .b(16'h0000), .sel(zx), .out(x1));
    not16_gate no1 (.a(x1), .out(ngx));
    mux16_gate mu2 (.a(x1), .b(ngx), .sel(nx), .out(x2));
    mux16_gate mu3 (.a(y), .b(16'h0000), .sel(zy), .out(y1));
    not16_gate no2 (.a(y1), .out(ngy));
    mux16_gate mu4 (.a(y1), .b(ngy), .sel(ny), .out(y2));
    and16_gate an1 (.a(x2), .b(y2), .out(xy1));
    add16_gate ad1 (.a(x2), .b(y2), .out(xy2));
    mux16_gate mu5 (.a(xy1), .b(xy2), .sel(f), .out(xy3));
    not16_gate no3 (.a(xy3), .out(ngxy3));
    mux16_gate mu6 (.a(xy3), .b(ngxy3), .sel(no), .out(out));
    assign ng = out[15];
    assign lo = (|out[7:0]);
    assign hi = (|out[15:8]);
    or_gate or1 (.a(lo), .b(hi), .out(any));
    not_gate not1 (.a(any), .out(zr));

endmodule