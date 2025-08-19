module majority(
    output major,
    input V1, V2, V3
);

    assign major = V1 & V2 | V2 & V3 | V3 & V1;

endmodule