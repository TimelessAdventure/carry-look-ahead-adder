module claa_8b (
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    output wire [7:0] sum,
    output wire       carry
);
  wire [6:0] w;

  CG C0 (.a(a[0]), .b(b[0]), .cin(cin),  .cg(w[0]));
  CG C1 (.a(a[1]), .b(b[1]), .cin(w[0]), .cg(w[1]));
  CG C2 (.a(a[2]), .b(b[2]), .cin(w[1]), .cg(w[2]));
  CG C3 (.a(a[3]), .b(b[3]), .cin(w[2]), .cg(w[3]));
  CG C4 (.a(a[4]), .b(b[4]), .cin(w[3]), .cg(w[4]));
  CG C5 (.a(a[5]), .b(b[5]), .cin(w[4]), .cg(w[5]));
  CG C6 (.a(a[6]), .b(b[6]), .cin(w[5]), .cg(w[6]));
  CG C7 (.a(a[7]), .b(b[7]), .cin(w[6]), .cg(carry));

  F_A F0 (.a(a[0]), .b(b[0]), .cin(cin),  .sum(sum[0]), .cout());
  F_A F1 (.a(a[1]), .b(b[1]), .cin(w[0]), .sum(sum[1]), .cout());
  F_A F2 (.a(a[2]), .b(b[2]), .cin(w[1]), .sum(sum[2]), .cout());
  F_A F3 (.a(a[3]), .b(b[3]), .cin(w[2]), .sum(sum[3]), .cout());
  F_A F4 (.a(a[4]), .b(b[4]), .cin(w[3]), .sum(sum[4]), .cout());
  F_A F5 (.a(a[5]), .b(b[5]), .cin(w[4]), .sum(sum[5]), .cout());
  F_A F6 (.a(a[6]), .b(b[6]), .cin(w[5]), .sum(sum[6]), .cout());
  F_A F7 (.a(a[7]), .b(b[7]), .cin(w[6]), .sum(sum[7]), .cout());
endmodule
