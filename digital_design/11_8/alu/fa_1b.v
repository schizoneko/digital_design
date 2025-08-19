module fa_1b (
    input  a, b, cin,
    output sum, cout
);
    wire XOR1, AND1, AND2;

    xor (XOR1, a, b);
    xor (sum, XOR1, cin);

    and (AND1, a, b);
    and (AND2, XOR1, cin);
    or  (cout, AND1, AND2);
endmodule
