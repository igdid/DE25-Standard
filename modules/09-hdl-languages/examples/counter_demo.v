// Параметризуемый счётчик на Verilog-2001.
module counter_demo #(
    parameter WIDTH = 8
) (
    input clk,
    input reset_n,
    input enable,
    output reg [WIDTH-1:0] count,
    output reg is_zero,
    output reg parity
);

    // Тактовый процесс: неблокирующее присваивание обновляет регистр по фронту.
    always @(posedge clk or negedge reset_n) begin
        if (!reset_n)
            count <= {WIDTH{1'b0}};
        else if (enable)
            count <= count + 1'b1;
    end

    // Комбинационный процесс; все выходы задаются при каждом вычислении.
    always @* begin
        is_zero = (count == {WIDTH{1'b0}});
        parity  = ^count;
    end

endmodule
