module alu_bi(
input[7:0] A,
input[7:0]B,
input[2:0]OPCODE,
output[7:0]OUTPUT
);
wire[7:0]real_A=8'h05;
wire[7:0]real_B;
assign OUTPUT=(OPCODE==3'B000)?(~real_A):
              (OPCODE==3'B001)?(real_A|real_B):
              (OPCODE==3'B010)?(real_A^real_B):
              (OPCODE==3'B011)?(real_A&real_B):
              (OPCODE==3'B100)?(real_A[3:0]*real_B[3:0]):
              (OPCODE==3'B101)?(real_A+real_B):
              (OPCODE==3'B110)?(real_A-real_B):
                8'B0000000;
endmodule