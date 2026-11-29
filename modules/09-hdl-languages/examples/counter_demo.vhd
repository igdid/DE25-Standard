-- Параметризуемый счётчик: reset, clock enable и комбинационные выходы.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_demo is
    generic (
        WIDTH : positive := 8
    );
    port (
        clk     : in  std_logic;
        reset_n : in  std_logic;
        enable  : in  std_logic;
        count   : out std_logic_vector(WIDTH-1 downto 0);
        is_zero : out std_logic;
        parity  : out std_logic
    );
end entity counter_demo;

architecture rtl of counter_demo is
    signal count_q : unsigned(WIDTH-1 downto 0) := (others => '0');
begin
    -- Тактовый процесс: signal assignment обновляет регистр по фронту.
    process (clk, reset_n)
    begin
        if reset_n = '0' then
            count_q <= (others => '0');
        elsif rising_edge(clk) then
            if enable = '1' then
                count_q <= count_q + 1;
            end if;
        end if;
    end process;

    count <= std_logic_vector(count_q);

    -- Комбинационный процесс VHDL-2008.
    process (all)
        variable parity_value : std_logic;
    begin
        if count_q = to_unsigned(0, WIDTH) then
            is_zero <= '1';
        else
            is_zero <= '0';
        end if;

        parity_value := '0';
        for bit_index in count_q'range loop
            parity_value := parity_value xor count_q(bit_index);
        end loop;
        parity <= parity_value;
    end process;
end architecture rtl;
