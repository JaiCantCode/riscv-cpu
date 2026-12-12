`include "RV32_INSTRUCTION_OPCODES.svh"


module imm_gen (
    input  logic [31:0] instr,
    input  logic [2:0]  imm_sel,
    output logic [31:0] imm
);

imm_sel_e im;

always_comb begin
    im = imm_sel_e'(imm_sel);
    case (im)
        IMM_S: begin
            imm = {
                {20{instr[31]}},
                instr[31:25],
                instr[11:7]
                };
        end
        IMM_I: begin
            imm = {
                {20{instr[31]}},
                instr[31:20]
            };
        end
        IMM_B: begin
            imm = {
                {19{instr[31]}}, 
                instr[31],
                instr[7],
                instr[30:25],
                instr[11:8],
                1'b0
            };
        end
        IMM_U: begin
            imm = {
                instr[31:12],
                12'b0
            };
        end
        IMM_J: begin
            imm = {
                {11{instr[31]}},
                instr[31],
                instr[19:12],
                instr[20],
                instr[30:21],
                1'b0
            };
        end
        default: imm = '0; 
    endcase
end
endmodule
