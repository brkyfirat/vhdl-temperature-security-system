library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity rgb_led_controller is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        temperature : in STD_LOGIC_VECTOR(7 downto 0);
        led_r : out STD_LOGIC;
        led_g : out STD_LOGIC;
        led_b : out STD_LOGIC
    );
end rgb_led_controller;

architecture Behavioral of rgb_led_controller is
    signal tens : integer range 0 to 9;
    signal unit : integer range 0 to 9;
    signal temp_int : integer range 0 to 99;
begin
    tens <= to_integer(unsigned(temperature(7 downto 4)));
    unit <= to_integer(unsigned(temperature(3 downto 0)));
    temp_int <= (tens * 10) + unit;

    process(clk, reset)
    begin
        if reset = '1' then
            led_r <= '0';
            led_g <= '0';
            led_b <= '0';
        elsif rising_edge(clk) then
            if temp_int <=27 then
                led_r <= '1';
                led_g <= '0';
                led_b <= '0';
            else
                led_r <= '0';
                led_g <= '1';
                led_b <= '0';
            end if;
        end if;
    end process;
end Behavioral;
