library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity digital_thermometer_top is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        vauxp6 : in STD_LOGIC;
        vauxn6 : in STD_LOGIC;
        unit_select : in STD_LOGIC;
        an : out STD_LOGIC_VECTOR(3 downto 0);
        seg : out STD_LOGIC_VECTOR(6 downto 0);
        led_r : out STD_LOGIC;
        led_g : out STD_LOGIC;
        led_b : out STD_LOGIC;
        buzzer : out STD_LOGIC;
        alarm_led : out STD_LOGIC;
        servo_pin : out STD_LOGIC;
        fan_pin : out STD_LOGIC
    );
end digital_thermometer_top;

architecture Behavioral of digital_thermometer_top is
    component clock_divider
    Port (
        clk_in : in STD_LOGIC;
        reset : in STD_LOGIC;
        clk_1khz : out STD_LOGIC;
        clk_2hz : out STD_LOGIC
    );
end component;
component xadc_wrapper
Port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    vauxp6 : in STD_LOGIC;
    vauxn6 : in STD_LOGIC;
    adc_data : out STD_LOGIC_VECTOR(11 downto 0);
    data_ready : out STD_LOGIC
);
end component;
component temp_converter
Port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    adc_data : in STD_LOGIC_VECTOR(11 downto 0);
    data_ready : in STD_LOGIC;
    unit_select : in STD_LOGIC; -- NEW
    celsius : out STD_LOGIC_VECTOR(15 downto 0);
    fahrenheit : out STD_LOGIC_VECTOR(15 downto 0);
    alarm_trigger : out STD_LOGIC;
    fan_trigger : out STD_LOGIC
);
end component;
component display_mux
Port (
    clk_100mhz : in STD_LOGIC;
    reset : in STD_LOGIC;
    bcd_in : in STD_LOGIC_VECTOR(15 downto 0);
    bcd_out : out STD_LOGIC_VECTOR(3 downto 0);
    an : out STD_LOGIC_VECTOR(3 downto 0)
);
end component;
component seven_segment_driver
Port (
    bcd_in : in STD_LOGIC_VECTOR(3 downto 0);
    seg : out STD_LOGIC_VECTOR(6 downto 0)
);
end component;
component alarm_controller
Port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    clk_2hz : in STD_LOGIC;
    clk_tone : in STD_LOGIC;
    temp_over_28 : in STD_LOGIC;
    buzzer : out STD_LOGIC;
    alarm_led : out STD_LOGIC
);
end component;
component servo_controller
Port (
    clk : in STD_LOGIC;
    reset : in STD_LOGIC;
    enable : in STD_LOGIC;
    servo_pwm : out STD_LOGIC
);
end component;
signal clk_1khz : STD_LOGIC;
signal clk_2hz : STD_LOGIC;
signal adc_data : STD_LOGIC_VECTOR(11 downto 0);
signal data_ready : STD_LOGIC;
signal celsius : STD_LOGIC_VECTOR(15 downto 0);
signal fahrenheit : STD_LOGIC_VECTOR(15 downto 0);
signal alarm_trigger : STD_LOGIC;
signal fan_trigger : STD_LOGIC;
signal display_data : STD_LOGIC_VECTOR(15 downto 0);
signal temp_byte : STD_LOGIC_VECTOR(7 downto 0);
signal current_digit : STD_LOGIC_VECTOR(3 downto 0);
begin
display_data <= fahrenheit when unit_select = '1' else celsius;
temp_byte <= celsius(7 downto 0);
fan_pin <= fan_trigger;
servo_inst : servo_controller
port map (
    clk => clk,
    reset => reset,
    enable => fan_trigger,
    servo_pwm => servo_pin
);
clk_div_inst : clock_divider
port map (
    clk_in => clk,
    reset => reset,
    clk_1khz => clk_1khz,
    clk_2hz => clk_2hz
);
xadc_inst : xadc_wrapper
port map (
    clk => clk,
    reset => reset,
    vauxp6 => vauxp6,
    vauxn6 => vauxn6,
    adc_data => adc_data,
    data_ready => data_ready
);
temp_conv_inst : temp_converter
port map (
    clk => clk,
    reset => reset,
    adc_data => adc_data,
    data_ready => data_ready,
    unit_select => unit_select, -- NEW
    celsius => celsius,
    fahrenheit => fahrenheit,
    alarm_trigger => alarm_trigger,
    fan_trigger => fan_trigger
);
display_mux_inst : display_mux
port map (
    clk_100mhz => clk,
    reset => reset,
    bcd_in => display_data,
    bcd_out => current_digit,
    an => an
);
seg_driver_inst : seven_segment_driver
port map (
    bcd_in => current_digit,
    seg => seg
);
led_r <= not fan_trigger;
led_b <= '0';
led_g <= fan_trigger;
alarm_inst : alarm_controller
port map (
    clk => clk,
    reset => reset,
    clk_2hz => clk_2hz,
    clk_tone => clk_1khz,
    temp_over_28 => alarm_trigger,
    buzzer => buzzer,
    alarm_led => alarm_led
);
end Behavioral;
