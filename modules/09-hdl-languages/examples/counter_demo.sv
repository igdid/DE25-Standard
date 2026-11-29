// Параметризуемый счётчик: reset, clock enable и комбинационные выходы.
module counter_demo #(
    parameter int unsigned WIDTH = 8
) (
    input  logic             clk,
    input  logic             reset_n,
    input  logic             enable,
    output logic [WIDTH-1:0] count,
    output logic             is_zero,
    output logic             parity
);

    // Тактовая логика: неблокирующее присваивание обновляет регистр по фронту.
    always_ff @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            count <= '0;
        else if (enable)
            count <= count + 1'b1;
    end

    // Комбинационная логика пересчитывается при изменении count.
    always_comb begin
        is_zero = (count == '0);
        parity  = ^count;
    end

endmodule
