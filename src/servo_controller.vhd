library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity servo_controller is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        enable : in STD_LOGIC;
        servo_pwm : out STD_LOGIC
    );
end servo_controller;

architecture Behavioral of servo_controller is
    constant PWM_PERIOD : integer := 1999999;
    constant POS_CLOSED : integer := 50000;
    constant POS_OPEN : integer := 150000;
    constant STEP_SIZE : integer := 200;
    constant STEP_DELAY : integer := 200000;
    signal pwm_count : integer range 0 to PWM_PERIOD := 0;
    signal pulse_width : integer range 0 to 250000 := POS_CLOSED;
    signal target_width : integer range 0 to 250000 := POS_CLOSED;
    signal step_counter : integer range 0 to STEP_DELAY := 0;
begin

    process(clk, reset)
    begin
        if reset = '1' then
            target_width <= POS_CLOSED;
        elsif rising_edge(clk) then
            if enable = '1' then
                target_width <= POS_OPEN;
            else
                target_width <= POS_CLOSED;
            end if;
        end if;
    end process;

    process(clk, reset)
    begin
        if reset = '1' then
            pulse_width <= POS_CLOSED;
            step_counter <= 0;
        elsif rising_edge(clk) then
            if step_counter < STEP_DELAY then
                step_counter <= step_counter + 1;
            else
                step_counter <= 0;
                if pulse_width < target_width then
                    if (target_width - pulse_width) > STEP_SIZE then
                        pulse_width <= pulse_width + STEP_SIZE;
                    else
                        pulse_width <= target_width;
                    end if;
                elsif pulse_width > target_width then
                    if (pulse_width - target_width) > STEP_SIZE then
                        pulse_width <= pulse_width - STEP_SIZE;
                    else
                        pulse_width <= target_width;
                    end if;
                end if;
            end if;
        end if;
    end process;

    process(clk, reset)
    begin
        if reset = '1' then
            pwm_count <= 0;
            servo_pwm <= '0';
        elsif rising_edge(clk) then
            if pwm_count < PWM_PERIOD then
                pwm_count <= pwm_count + 1;
            else
                pwm_count <= 0;
            end if;
            if pwm_count < pulse_width then
                servo_pwm <= '1';
            else
                servo_pwm <= '0';
            end if;
        end if;
    end process;
end Behavioral;
