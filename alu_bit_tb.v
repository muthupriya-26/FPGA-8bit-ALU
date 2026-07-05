module alu_bit_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] OPCODE;
wire [7:0] OUTPUT;

// Instantiate the ALU
alu_bi uut (
    .A(A),
    .B(B),
    .OPCODE(OPCODE),
    .OUTPUT(OUTPUT)
);

initial begin

    // Test values
    A = 8'b00001111;    // 3
    B = 8'b00000101;    // 2

    OPCODE = 3'b000;   // NOT
    #10;

    OPCODE = 3'b001;   // AND
    #10;

    OPCODE = 3'b010;   // OR
    #10;

    OPCODE = 3'b011;   // XOR
    #10;

    OPCODE = 3'b100;   // Multiply
    #10;

    OPCODE = 3'b101;   // Addition
    #10;

    OPCODE = 3'b110;   // Subtraction
    #10;

    OPCODE = 3'b111;   // Zero output
    #10;

    $stop;

end

endmodule