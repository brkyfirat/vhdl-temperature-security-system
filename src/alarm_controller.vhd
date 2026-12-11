library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity alarm_controller is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        clk_2hz : in STD_LOGIC;
        clk_tone : in STD_LOGIC;
        temp_over_28 : in STD_LOGIC;
        buzzer : out STD_LOGIC;
        alarm_led : out STD_LOGIC
    );
end alarm_controller;

architecture Behavioral of alarm_controller is
begin
    alarm_led <= clk_2hz when temp_over_28 = '1' else '0';
    buzzer <= clk_tone when (temp_over_28 = '1' and clk_2hz = '1') else '0';
end Behavioral;
