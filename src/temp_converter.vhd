library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity temp_converter is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        adc_data : in STD_LOGIC_VECTOR(11 downto 0);
        data_ready : in STD_LOGIC;
        unit_select : in STD_LOGIC;
        celsius : out STD_LOGIC_VECTOR(15 downto 0);
        fahrenheit : out STD_LOGIC_VECTOR(15 downto 0);
        alarm_trigger : out STD_LOGIC;
        fan_trigger : out STD_LOGIC
    );
end temp_converter;

architecture Behavioral of temp_converter is
    signal accumulator : unsigned(13 downto 0) := (others => '0');
    signal sample_cnt : integer range 0 to 3 := 0;
    signal displayed_temp_c : integer := 0;
    signal displayed_temp_f : integer := 0;
    signal update_counter : integer range 0 to 127 := 0;
    signal temp_stable_count : integer range 0 to 15 := 0;
    signal alarm_active_reg : std_logic := '0';
    signal fan_active_reg : std_logic := '0';
begin

    process(clk, reset)
        variable temp_calc : unsigned(19 downto 0);
        variable temp_c_int : integer;
        variable temp_f_int : integer;
        variable avg_adc : unsigned(11 downto 0);
        variable sum_temp : unsigned(13 downto 0);
        variable digit0, digit1, digit2, digit3 : integer;
    begin
        if reset = '1' then
            celsius <= (others => '0');
            fahrenheit <= (others => '0');
            alarm_trigger <= '0';
            fan_trigger <= '0';
            accumulator <= (others => '0');
            sample_cnt <= 0;
            alarm_active_reg <= '0';
            fan_active_reg <= '0';
            displayed_temp_c <= 0;
            displayed_temp_f <= 0;
            update_counter <= 0;
            temp_stable_count <= 0;
        elsif rising_edge(clk) then
            if data_ready = '1' then
                if sample_cnt < 3 then
                    accumulator <= accumulator + resize(unsigned(adc_data), 14);
                    sample_cnt <= sample_cnt + 1;
                else
                    sum_temp := accumulator + resize(unsigned(adc_data), 14);
                    avg_adc := resize(sum_temp / 4, 12);
                    accumulator <= (others => '0');
                    sample_cnt <= 0;
                    temp_calc := avg_adc * to_unsigned(25, 8);
                    if temp_calc > 51200 then
                        temp_c_int := to_integer(temp_calc(19 downto 10)) - 50;
                    else
                        temp_c_int := 0;
                    end if;
                    temp_f_int := (temp_c_int * 9) / 5 + 32;
                    if update_counter < 127 then
                        update_counter <= update_counter + 1;
                    else
                        update_counter <= 0;
                        if abs(temp_c_int - displayed_temp_c) >= 1 then
                            if temp_stable_count < 15 then
                                temp_stable_count <= temp_stable_count + 1;
                            else
                                displayed_temp_c <= temp_c_int;
                                displayed_temp_f <= temp_f_int;
                                temp_stable_count <= 0;
                            end if;
                        else
                            temp_stable_count <= 0;
                        end if;
                    end if;
                    if alarm_active_reg = '0' then
                        if temp_c_int >= 28 then
                            alarm_active_reg <= '1';
                        end if;
                    else
                        if temp_c_int < 27 then
                            alarm_active_reg <= '0';
                        end if;
                    end if;
                    alarm_trigger <= alarm_active_reg;
                    if fan_active_reg = '0' then
                        if temp_c_int >= 28 then
                            fan_active_reg <= '1';
                        end if;
                    else
                        if temp_c_int < 26 then
                            fan_active_reg <= '0';
                        end if;
                    end if;
                    fan_trigger <= fan_active_reg;
                    digit3 := 0;
                    if displayed_temp_c < 0 then
                        digit3 := 15;
                        temp_c_int := abs(displayed_temp_c);
                    else
                        temp_c_int := displayed_temp_c;
                    end if;
                    digit2 := (temp_c_int / 10) mod 10;
                    digit1 := temp_c_int mod 10;
                    digit0 := 12;
                    celsius <= std_logic_vector(to_unsigned(digit3, 4)) &
                    std_logic_vector(to_unsigned(digit2, 4)) &
                    std_logic_vector(to_unsigned(digit1, 4)) &
                    std_logic_vector(to_unsigned(digit0, 4));
                    digit3 := 0;
                    if displayed_temp_f < 0 then
                        digit3 := 15;
                        temp_f_int := abs(displayed_temp_f);
                    else
                        temp_f_int := displayed_temp_f;
                    end if;
                    if temp_f_int >= 100 then
                        digit2 := (temp_f_int / 100) mod 10;
                        digit1 := (temp_f_int / 10) mod 10;
                        digit0 := 13;
                    else
                        digit2 := (temp_f_int / 10) mod 10;
                        digit1 := temp_f_int mod 10;
                        digit0 := 13;
                    end if;
                    fahrenheit <= std_logic_vector(to_unsigned(digit3, 4)) &
                    std_logic_vector(to_unsigned(digit2, 4)) &
                    std_logic_vector(to_unsigned(digit1, 4)) &
                    std_logic_vector(to_unsigned(digit0, 4));
                end if;
            end if;
        end if;
    end process;
end Behavioral;
