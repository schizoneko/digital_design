module majority (
    input V1, V2, V3,
    output reg major
);

    always @(V1, V2, V3)
    begin 
        if (V1 && V2 || V2 && V3 || V3 && V1)
            major = 1;
        else major =0;
    end
    
endmodule