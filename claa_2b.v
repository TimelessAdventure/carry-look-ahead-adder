module claa_2b (
    input  wire a1,
    input  wire b1,
    input  wire cin,
    input  wire a2,
    input  wire b2,
    output wire s1,
    output wire s2,
    output wire carry
);
  wire w1;

  CG C1 (
      .a  (a1),
      .b  (b1),
      .cin(cin),
      .cg (w1)
  );

  CG C2 (
      .a  (a2),
      .b  (b2),
      .cin(w1),
      .cg (carry)
  );

  F_A F1 (
      .a   (a1),
      .b   (b1),
      .cin (cin),
      .sum (s1),
      .cout()
  );

  F_A F2 (
      .a   (a2),
      .b   (b2),
      .cin (w1),
      .sum (s2),
      .cout()
  );
endmodule
