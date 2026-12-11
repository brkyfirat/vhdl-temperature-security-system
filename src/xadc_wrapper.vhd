library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity xadc_wrapper is
    Port (
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        vauxp6 : in STD_LOGIC;
        vauxn6 : in STD_LOGIC;
        adc_data : out STD_LOGIC_VECTOR(11 downto 0);
        data_ready : out STD_LOGIC
    );
end xadc_wrapper;

architecture Behavioral of xadc_wrapper is
    component xadc_wiz_0
    port (
        daddr_in : in STD_LOGIC_VECTOR (6 downto 0);
        den_in : in STD_LOGIC;
        di_in : in STD_LOGIC_VECTOR (15 downto 0);
        dwe_in : in STD_LOGIC;
        do_out : out STD_LOGIC_VECTOR (15 downto 0);
        drdy_out : out STD_LOGIC;
        dclk_in : in STD_LOGIC;
        reset_in : in STD_LOGIC;
        vauxp6 : in STD_LOGIC;
        vauxn6 : in STD_LOGIC;
        busy_out : out STD_LOGIC;
        channel_out : out STD_LOGIC_VECTOR (4 downto 0);
        eoc_out : out STD_LOGIC;
        eos_out : out STD_LOGIC;
        ot_out : out STD_LOGIC;
        vccaux_alarm_out : out STD_LOGIC;
        vccint_alarm_out : out STD_LOGIC;
        user_temp_alarm_out : out STD_LOGIC;
        alarm_out : out STD_LOGIC;
        vp_in : in STD_LOGIC;
        vn_in : in STD_LOGIC
    );
end component;
signal do_out : STD_LOGIC_VECTOR(15 downto 0);
signal drdy : STD_LOGIC;
signal eoc : STD_LOGIC;
signal den : STD_LOGIC := '0';
signal eoc_prev : STD_LOGIC := '0';
signal channel_out : STD_LOGIC_VECTOR(4 downto 0);
signal busy_s : STD_LOGIC;
signal eos_s : STD_LOGIC;
begin
xadc_inst : xadc_wiz_0
port map (
    daddr_in => "0010110",
    den_in => den,
    di_in => (others => '0'),
    dwe_in => '0',
    do_out => do_out,
    drdy_out => drdy,
    dclk_in => clk,
    reset_in => reset,
    vauxp6 => vauxp6,
    vauxn6 => vauxn6,
    vp_in => '0',
    vn_in => '0',
    channel_out => channel_out,
    eoc_out => eoc,
    eos_out => eos_s,
    busy_out => busy_s,
    ot_out => open,
    vccaux_alarm_out => open,
    vccint_alarm_out => open,
    user_temp_alarm_out => open,
    alarm_out => open
);

process(clk)
begin
    if rising_edge(clk) then
        if reset = '1' then
            den <= '0';
            eoc_prev <= '0';
        else
            eoc_prev <= eoc;
            if eoc = '1' and eoc_prev = '0' then
                den <= '1';
            else
                den <= '0';
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if reset = '1' then
            adc_data <= (others => '0');
            data_ready <= '0';
        else
            if drdy = '1' and channel_out = "10110" then
                adc_data <= do_out(15 downto 4);
                data_ready <= '1';
            else
                data_ready <= '0';
            end if;
        end if;
    end if;
end process;
end Behavioral;
