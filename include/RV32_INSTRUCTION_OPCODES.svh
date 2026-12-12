`ifndef RV32_INSTRUCTION_OPCODES_SVH
`define RV32_INSTRUCTION_OPCODES_SVH

// Base Opcodes (Bits [6:0])
typedef enum logic [6:0] {
    OPCODE_LOAD     = 7'b0000011, // I-type: LB, LH, LW, LBU, LHU
    OPCODE_IMM      = 7'b0010011, // I-type: ADDI, SLTI, SLTIU, XORI, ORI, ANDI, SLLI, SRLI, SRAI
    OPCODE_AUIPC    = 7'b0010111, // U-type: AUIPC
    OPCODE_STORE    = 7'b0100011, // S-type: SB, SH, SW
    OPCODE_REG      = 7'b0110011, // R-type: ADD, SUB, SLL, SLT, SLTU, XOR, SRL, SRA, OR, AND
    OPCODE_LUI      = 7'b0110111, // U-type: LUI
    OPCODE_BRANCH   = 7'b1100011, // B-type: BEQ, BNE, BLT, BGE, BLTU, BGEU
    OPCODE_JALR     = 7'b1100111, // I-type: JALR
    OPCODE_JAL      = 7'b1101111, // J-type: JAL
    OPCODE_SYSTEM   = 7'b1110011, // I-type: ECALL, EBREAK, CSR*
    OPCODE_FENCE    = 7'b0001111  // I-type: FENCE, FENCE.I
} rv32i_opcode_e;

// Funct3 Encodings (Bits [14:12])
// ALU Operations (used with OPCODE_REG and OPCODE_IMM)
typedef enum logic [2:0] {
    FUNCT3_ADD_SUB  = 3'b000,
    FUNCT3_SLL      = 3'b001,
    FUNCT3_SLT      = 3'b010,
    FUNCT3_SLTU     = 3'b011,
    FUNCT3_XOR      = 3'b100,
    FUNCT3_SRL_SRA  = 3'b101,
    FUNCT3_OR       = 3'b110,
    FUNCT3_AND      = 3'b111
} rv32i_funct3_alu_e;

// Branch Operations (used with OPCODE_BRANCH)
typedef enum logic [2:0] {
    FUNCT3_BEQ      = 3'b000,
    FUNCT3_BNE      = 3'b001,
    FUNCT3_BLT      = 3'b100,
    FUNCT3_BGE      = 3'b101,
    FUNCT3_BLTU     = 3'b110,
    FUNCT3_BGEU     = 3'b111
} rv32i_funct3_branch_e;

// Load & Store Widths (used with OPCODE_LOAD and OPCODE_STORE)
typedef enum logic [2:0] {
    FUNCT3_BYTE     = 3'b000, // LB / SB
    FUNCT3_HALF     = 3'b001, // LH / SH
    FUNCT3_WORD     = 3'b010, // LW / SW
    FUNCT3_BYTE_U   = 3'b100, // LBU
    FUNCT3_HALF_U   = 3'b101  // LHU
} rv32i_funct3_mem_e;

// Funct7 Encodings (Bits [31:25])
typedef enum logic [6:0] {
    FUNCT7_NORMAL   = 7'b0000000, // ADD, SRL, SRLI, etc.
    FUNCT7_ALT      = 7'b0100000  // SUB, SRA, SRAI
} rv32i_funct7_e;

// Decoded Internal ALU Control Enum
typedef enum logic [3:0] {
    ALU_ADD,
    ALU_SUB,
    ALU_SLL,
    ALU_SLT,
    ALU_SLTU,
    ALU_XOR,
    ALU_SRL,
    ALU_SRA,
    ALU_OR,
    ALU_AND
} alu_op_e;

typedef enum logic [2:0] {
    IMM_I, IMM_S, IMM_B, IMM_U, IMM_J
} imm_sel_e;
`endif
