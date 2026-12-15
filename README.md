# Carry Look-Ahead Adder 

Verilog hardware implementations of 2-bit and 8-bit carry look-ahead adder (`claa`) top modules built from carry-generation (`CG`) and full-adder (`F_A`) submodules.

## Modules Included

* **`CG` (Carry Generator):** Computes look-ahead carry.
* **`F_A` (Full Adder):** Computes sum and cout.
* **`claa_2b` (2-Bit):** Adds two 2-bit operands (`a1`, `b1` and `a2`, `b2`) with `cin`, producing sum bits `s1`, `s2` and output `carry`.
* **`claa_8b` (8-Bit):** Adds two 8-bit buses (`a[7:0]`, `b[7:0]`) with `cin`, producing `sum[7:0]` and output `carry`.
