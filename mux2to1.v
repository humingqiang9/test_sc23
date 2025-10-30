// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire [0:0] sel,      // Seleccion: 0 para in0, 1 para in1
    input wire [0:0] in0,      // Entrada 0
    input wire [0:0] in1,      // Entrada 1
    output wire [0:0] out      // Salida
);

    // Asignación de salida basada en la selección
    assign out = sel ? in1 : in0;

endmodule