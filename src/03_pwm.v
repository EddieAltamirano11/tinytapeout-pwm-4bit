// Proyecto 3: PWM de 4 bits
// ui[3:0] = ciclo de trabajo (0..15)
// uo[0] = señal PWM; uo[7] = indicador que replica la PWM.
// El contador recorre 0..15. duty=0 produce 0% y duty=15 produce 15/16.
// Para obtener 100% exacto se puede ampliar el contador/comparador a 5 bits.

module proyecto3_pwm (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] ui,
    output reg  [7:0] uo
);
    reg [3:0] fase;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            fase <= 4'd0;
        else
            fase <= fase + 1'b1;
    end

    always @* begin
        uo = 8'h00;
        uo[0] = (fase < ui[3:0]);
        uo[7] = (fase < ui[3:0]);
    end
endmodule
