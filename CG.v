module CG(
    input a, b, cin, 
    output cg
    );
assign cg=((a&b)|((a|b)&cin));
endmodule
