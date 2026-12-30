library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_spi_master is
end tb_spi_master;

architecture sim of tb_spi_master is
    constant N       : positive := 1;
    constant W       : positive := 16;
    constant DATA_S0 : std_logic_vector(W - 1 downto 0) := x"0320";

    signal clk       : std_logic := '0';
    signal rst       : std_logic := '1';
    signal start     : std_logic := '0';
    signal slave_sel : std_logic_vector(7 downto 0) := x"00";
    signal tx_data   : std_logic_vector(W - 1 downto 0) := (others => '0');
    signal rx_data   : std_logic_vector(W - 1 downto 0);
    signal busy      : std_logic;
    signal done      : std_logic;
    signal sclk      : std_logic;
    signal mosi      : std_logic;
    signal miso      : std_logic := 'Z';
    signal cs_n_vec  : std_logic_vector(N - 1 downto 0);
begin

   
    clk <= not clk after 5 ns;

    dut : entity work.spi_master
        generic map (
            DATA_W   => W,
            N_SLAVES => N,
            DIV      => 50
        )
        port map (
            clk       => clk,
            rst       => rst,
            start     => start,
            slave_sel => slave_sel,
            cpol      => '0',
            cpha      => '0',
            tx_data   => tx_data,
            rx_data   => rx_data,
            busy      => busy,
            done      => done,
            sclk      => sclk,
            mosi      => mosi,
            miso      => miso,
            cs_n_vec  => cs_n_vec
        );

    slave0 : process
    begin
        wait until cs_n_vec(0) = '0';
        for i in W - 1 downto 0 loop
            miso <= DATA_S0(i);
            if i > 0 then
                wait until falling_edge(sclk);
            end if;
        end loop;
        wait until cs_n_vec(0) = '1';
        miso <= 'Z';
    end process;

    -- Kich ban kiem thu
    stim : process
    begin
        wait for 100 ns;
        rst <= '0';
        wait for 100 ns;

        slave_sel <= x"00";
        tx_data   <= x"0000";
        wait for 20 ns;

        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';

        wait until done = '1';
        wait for 20 ns;

        assert rx_data = DATA_S0
            report "FAIL: slave 0 doc sai du lieu"
            severity error;

        report "PASS: HOAN TAT - slave 0 doc dung du lieu 0x0320" severity note;
        wait for 200 ns;
        wait;
    end process;

end sim;