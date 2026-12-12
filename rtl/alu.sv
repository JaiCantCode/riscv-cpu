`include "RV32_INSTRUCTION_OPCODES.svh"


module alu (
    input logic [31:0] d0,
    input logic [31:0] d1,
    input [3:0] alu_op,
    output logic [31:0] result
);

alu_op_e op;

always_comb begin
    op = alu_op_e'(alu_op);    
    case (op)
        ALU_ADD: result = d0 + d1;
        ALU_SUB: result = d0 - d1;
        ALU_SLL: result = d0 << d1[4:0];
        ALU_SRL: result = d0 >> d1[4:0];
        ALU_SRA: result = $unsigned($signed(d0) >>> d1[4:0]);
        ALU_SLT: result = 32'($signed(d0) < $signed(d1));
        ALU_SLTU: result = 32'(d0 < d1);
        ALU_XOR: result = d0 ^ d1;
        ALU_OR: result = d0 | d1;
        ALU_AND: result = d0 & d1;
        default: result = '0;
    endcase
end

endmodule
