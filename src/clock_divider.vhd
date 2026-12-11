library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity clock_divider is
    Port (
        clk_in : in STD_LOGIC;
        reset : in STD_LOGIC;
        clk_1khz : out STD_LOGIC;
        clk_2hz : out STD_LOGIC
    );
end clock_divider;

architecture Behavioral of clock_divider is
    constant CLK_FREQ : integer := 100_000_000;
    constant DIV_1KHZ : integer := CLK_FREQ / 2000;
    constant DIV_2HZ : integer := CLK_FREQ / 4;
    signal counter_1khz : integer range 0 to DIV_1KHZ - 1 := 0;
    signal counter_2hz : integer range 0 to DIV_2HZ - 1 := 0;
    signal clk_1khz_i : STD_LOGIC := '0';
    signal clk_2hz_i : STD_LOGIC := '0';
begin

    process(clk_in, reset)
    begin
        if reset = '1' then
            counter_1khz <= 0;
            counter_2hz <= 0;
            clk_1khz_i <= '0';
            clk_2hz_i <= '0';
        elsif rising_edge(clk_in) then
            if counter_1khz = DIV_1KHZ - 1 then
                counter_1khz <= 0;
                clk_1khz_i <= not clk_1khz_i;
            else
                counter_1khz <= counter_1khz + 1;
            end if;
            if counter_2hz = DIV_2HZ - 1 then
                counter_2hz <= 0;
                clk_2hz_i <= not clk_2hz_i;
            else
                counter_2hz <= counter_2hz + 1;
            end if;
        end if;
    end process;
    clk_1khz <= clk_1khz_i;
    clk_2hz <= clk_2hz_i;
end Behavioral;
