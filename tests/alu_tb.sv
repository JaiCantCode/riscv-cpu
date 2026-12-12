module alu_tb;
    logic [31:0] d0;
    logic [31:0] d1;
    logic [3:0] alu_op;
    logic [31:0] result;

    alu dut (
        .d0    (d0),
        .d1    (d1),
        .alu_op(alu_op),
        .result(result)
    );

    initial begin
        d0 = 32'b0;
        d1 = 32'b0;
        alu_op = 4'b0000;
        
        // ADD
        #1;
        d0 = 32'd10;
        d1 = 32'd15;
        alu_op = 4'b0000;
        #1;
        $display("d0: %d | d1: %d | alu_op: %b | result: %d", 
                d0,d1,alu_op,result);
        
        // SUB
        #1;
        d0 = 32'd100;
        d1 = 32'd50;
        alu_op = 4'b0001;
        #1;
        $display("d0: %d | d1: %d | alu_op: %b | result: %d", 
                d0,d1,alu_op,result);

        // SLL
        #1;
        d0 = 32'b001101;
        d1 = 32'd2;
        alu_op = 4'b0010;
        #1;
        $display("d0: %b | d1: %d | alu_op: %b | result: %b", 
                d0,d1,alu_op,result);

        // SRL
                #1;
        d0 = 32'b110100;
        d1 = 32'd2;
        alu_op = 4'b0011;
        #1;
        $display("d0: %b | d1: %d | alu_op: %b | result: %b", 
                d0,d1,alu_op,result);

        // AND
        #1;
        d0 = 32'b110110;
        d1 = 32'b101010;
        alu_op = 4'b0100;
        #1;
        $display("d0: %b | d1: %b | alu_op: %b | result: %b", 
                d0,d1,alu_op,result);
        
        // OR
        #1;
        d0 = 32'b110110;
        d1 = 32'b101010;
        alu_op = 4'b0101;
        #1;
        $display("d0: %b | d1: %b | alu_op: %b | result: %b", 
                d0,d1,alu_op,result);
        
        // XOR
        #1;
        d0 = 32'b110110;
        d1 = 32'b101010;
        alu_op = 4'b0110;
        #1;
        $display("d0: %b | d1: %b | alu_op: %b | result: %b", 
                d0,d1,alu_op,result);
        $finish; 
    end
endmodule
