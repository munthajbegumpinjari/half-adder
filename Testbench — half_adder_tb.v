`timescale 1ns/1ps

module half_adder_tb;

    reg A;
    reg B;

    wire Sum;
    wire Carry;

    // Instantiate the Half Adder
    half_adder uut (
        .A(A),
        .B(B),
        .Sum(Sum),
        .Carry(Carry)
    );

    initial begin
        $display("=================================");
        $display("       HALF ADDER TESTBENCH      ");
        $display("=================================");
        $display(" A  B  |  Sum  Carry");
        $display("--------------------");

        // Test case 1
        A = 0; B = 0;
        #10;
        $display(" %b  %b  |   %b     %b", A, B, Sum, Carry);

        // Test case 2
        A = 0; B = 1;
        #10;
        $display(" %b  %b  |   %b     %b", A, B, Sum, Carry);

        // Test case 3
        A = 1; B = 0;
        #10;
        $display(" %b  %b  |   %b     %b", A, B, Sum, Carry);

        // Test case 4
        A = 1; B = 1;
        #10;
        $display(" %b  %b  |   %b     %b", A, B, Sum, Carry);

        $display("--------------------");
        $display("Simulation completed.");
        
        $finish;
    end

endmodule