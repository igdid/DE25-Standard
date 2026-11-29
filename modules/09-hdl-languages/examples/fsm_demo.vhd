-- Минимальный автомат: IDLE -> RUN -> DONE -> IDLE.
library ieee;
use ieee.std_logic_1164.all;

entity fsm_demo is
    port (
        clk        : in  std_logic;
        reset_n    : in  std_logic;
        start      : in  std_logic;
        done       : out std_logic;
        state_code : out std_logic_vector(1 downto 0)
    );
end entity fsm_demo;

architecture rtl of fsm_demo is
    type state_t is (ST_IDLE, ST_RUN, ST_DONE);
    signal state, next_state : state_t := ST_IDLE;
begin
    -- Полная таблица переходов; when others задаёт безопасное восстановление.
    process (all)
    begin
        next_state <= state;
        case state is
            when ST_IDLE =>
                if start = '1' then
                    next_state <= ST_RUN;
                end if;
            when ST_RUN =>
                next_state <= ST_DONE;
            when ST_DONE =>
                next_state <= ST_IDLE;
            when others =>
                next_state <= ST_IDLE;
        end case;
    end process;

    -- Регистр состояния с асинхронным активным низким reset.
    process (clk, reset_n)
    begin
        if reset_n = '0' then
            state <= ST_IDLE;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    done <= '1' when state = ST_DONE else '0';

    with state select
        state_code <= "00" when ST_IDLE,
                      "01" when ST_RUN,
                      "10" when ST_DONE,
                      "11" when others;
end architecture rtl;
