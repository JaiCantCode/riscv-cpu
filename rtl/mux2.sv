module mux2 #(
    parameter int DATA_WIDTH = 32
    )(
    input logic [DATA_WIDTH-1:0] d0,
    input logic [DATA_WIDTH-1:0] d1,
    input logic sel,
    output logic [DATA_WIDTH-1:0] r
    );

    assign r = sel ? d1 : d0;

endmodule
