module instruction_decoder (
    input logic [31:0] instruction,
    output logic [2:0] instruction_type
);

logic [6:0] opcode;

logic [4:0] rd;
logic [4:0] rs1;
logic [4:0] rs2;

logic [2:0] func3;
logic [6:0] func7;

logic [11:0] imm_I;
logic [11:0] imm_S;
logic [19:0] imm_U;
logic signed [12:0] imm_B;
logic signed [20:0] imm_J;

assign opcode = instruction[6:0];

assign rd = instruction[11:7];
assign rs1 = instruction[19:15];
assign rs2 = instruction[24:20];

assign func3 = instruction[14:12];
assign func7 = instruction[31:25];

assign imm_I = instruction[31:20];
assign imm_U = instruction[31:12];
assign imm_S = {
    instruction[31:25],
    instruction[11:7]
};
assign imm_B = {
    instruction[31],
    instruction[7],
    instruction[30:25],
    instruction[11:8],
    1'b0
};
assign imm_J = {
    instruction[31],
    instruction[19:12],
    instruction[20],
    instruction[30:21],
    1'b0
};
always_comb begin
    case (opcode)
        // ======================= R-TYPE
        7'b0110011: begin
            case (func7)
                7'b0000000: begin
                    case (func3)
                        3'b000: begin // ADD

                        end
                        3'b001: begin // SLL

                        end
                        3'b010: begin // SLT

                        end
                        3'b011: begin // SLTU

                        end
                        3'b100: begin // XOR

                        end
                        3'b101: begin // SRL

                        end
                        3'b110: begin // OR

                        end
                        3'b111: begin // AND

                        end
                        default: ;
                    endcase
                end
                7'b0100000: begin
                    case(func3)
                        3'b000: begin // SUB

                        end
                        3'b101: begin // SRA

                        end
                        default: ;
                    endcase
                end
                default: ;
            endcase
        end
        // ======================= I-TYPE
        7'b0010011: begin
            case (func3)
                3'b000: begin // ADDI

                end
                3'b010: begin // SLTI

                end
                3'b011: begin // SLTIU

                end
                3'b100: begin // XORI

                end
                3'b110: begin // ORI

                end
                3'b111: begin // ANDI

                end
                3'b001: begin
                    case (func7)
                        7'b0000000: begin // SLLI

                        end
                        default: ;
                    endcase
                end
                3'b101: begin
                    case (func7)
                        7'b0000000: begin // SRLI

                        end
                        7'b0100000: begin // SRAI

                        end
                        default: ;
                    endcase
                end
                default: ;
            endcase
        end
        7'b0000011: begin
            case (func3)
                3'b000: begin // LB

                end
                3'b001: begin // LH

                end
                3'b010: begin // LW

                end
                3'b100: begin // LBU

                end
                3'b101: begin // LHU

                end
                default: ;
            endcase
        end
        7'b1100111: begin
            case (func3)
                3'b000: begin // JALR

                end
                default: ;
            endcase
        end
        // ======================= S-TYPE
        7'b0100011: begin
            case (func3)
                3'b000: begin // SB

                end
                3'b001: begin // SH

                end
                3'b010: begin // SW

                end
                default: ;
            endcase
        end
        // ======================= B-TYPE
        7'b1100011: begin
            case (func3)
                3'b000: begin // BEQ

                end
                3'b001: begin // BNE

                end
                3'b100: begin // BLT

                end
                3'b101: begin // BGE

                end
                3'b110: begin // BLTU

                end
                3'b111: begin // BGEU

                end
                default: ;
            endcase
        end
        // ======================= U-TYPE
        7'b0110111: begin     // LUI

        end
        7'b0010111: begin     // AUIPC

        end
        // ======================= J-TYPE
        7'b1101111: begin     // JAL

        end
        default: ;
    endcase
end

endmodule
