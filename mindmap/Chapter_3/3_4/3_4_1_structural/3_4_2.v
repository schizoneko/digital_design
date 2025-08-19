module half_adder(
    input X, Y,
    output S, C
);

    xor Sum(S, X, Y);
    and Carry(C, X, Y);
endmodule

module full_adder(
    input A, B, Cin,   
    output S, C        
);

    // xor SUM(S, X, Y, Cin);  

    // and CARRY(C, X, Y);     
    // and CARRY2(C, Y, Cin);  
    // and CARRY3(C, X, Cin);  
    
    // or CARRY_OUT(C, C, CARRY2, CARRY3);  

    wire C1, C2, S1;

    half_adder PARTSUM(A, B, S1, C1),
               SUM(S1, Cin, S, C2);
    
    or CARRY(C, C1, C2);

endmodule // Structural 

