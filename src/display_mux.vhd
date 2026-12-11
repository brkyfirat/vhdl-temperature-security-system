library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity display_mux is
    Port (
        clk_100mhz : in STD_LOGIC;
        reset : in STD_LOGIC;
        bcd_in : in STD_LOGIC_VECTOR(15 downto 0);
        bcd_out : out STD_LOGIC_VECTOR(3 downto 0);
        an : out STD_LOGIC_VECTOR(3 downto 0)
    );
end display_mux;

architecture Behavioral of display_mux is
    constant MUX_COUNT_MAX : INTEGER := 49999;
    signal r_mux_count : INTEGER range 0 to MUX_COUNT_MAX := 0;
    signal r_digit_select : UNSIGNED(1 downto 0) := (others => '0');
begin

    process(clk_100mhz, reset)
    begin
        if reset = '1' then
            r_mux_count <= 0;
            r_digit_select <= (others => '0');
        elsif rising_edge(clk_100mhz) then
            if r_mux_count < MUX_COUNT_MAX then
                r_mux_count <= r_mux_count + 1;
            else
                r_mux_count <= 0;
                r_digit_select <= r_digit_select + 1;
            end if;
        end if;
    end process;
    with r_digit_select select
    an <= "1110" when "00",
    "1101" when "01",
    "1011" when "10",
    "0111" when others;
    with r_digit_select select
    bcd_out <= bcd_in(3 downto 0) when "00",
    bcd_in(7 downto 4) when "01",
    bcd_in(11 downto 8) when "10",
    bcd_in(15 downto 12) when others;
end Behavioral;
