module mux3 #(
    parameter int DATA_WIDTH = 32
    )(
    input logic [DATA_WIDTH-1:0] d0,
    input logic [DATA_WIDTH-1:0] d1,
    input logic [DATA_WIDTH-1:0] d2,
    input logic [1:0] sel,
    output logic [DATA_WIDTH-1:0] r
    );

    always_comb begin
        case (sel)
            2'b00: r = d0;
            2'b01: r = d1;
            2'b10: r = d2;
            default: r = 1'b0;
        endcase
    end
endmodule

