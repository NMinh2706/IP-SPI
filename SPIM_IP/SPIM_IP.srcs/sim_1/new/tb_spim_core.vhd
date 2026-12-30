library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_spim_core is
    generic (W : positive := 8);
end tb_spim_core;

architecture sim of tb_spim_core is
    signal clk, rst, start : std_logic := '0';
    signal cpol, cpha      : std_logic := '0';
    signal tx_data, rx_data: std_logic_vector(W - 1 downto 0) := (others => '0');
    signal busy, done, sclk, mosi : std_logic;
    signal miso            : std_logic := '0';
    signal cs_n_vec        : std_logic_vector(0 downto 0);
    signal sel0 : std_logic_vector(7 downto 0) := (others => '0');

    signal slave_tx : std_logic_vector(W - 1 downto 0) := (others => '0');
    signal slave_rx : std_logic_vector(W - 1 downto 0) := (others => '0');
    signal sim_end  : boolean := false;

    constant PAT_M : std_logic_vector(15 downto 0) := x"A5C3";   
    constant PAT_S : std_logic_vector(15 downto 0) := x"3C96";   
begin

    clk <= not clk after 5 ns when not sim_end else clk;

    dut : entity work.spi_master
        generic map (DATA_W => W, N_SLAVES => 1, DIV => 50)
        port map (
            clk => clk, rst => rst, start => start, slave_sel => sel0,
            cpol => cpol, cpha => cpha,
            tx_data => tx_data, rx_data => rx_data,
            busy => busy, done => done,
            sclk => sclk, mosi => mosi, miso => miso, cs_n_vec => cs_n_vec
        );

    slave : process
        variable rx : std_logic_vector(W - 1 downto 0);
    begin
        wait until falling_edge(cs_n_vec(0));
        if cpha = '0' then
            miso <= slave_tx(W - 1);                    
            for i in W - 1 downto 0 loop
                if cpol = '0' then wait until rising_edge(sclk);   
                else               wait until falling_edge(sclk); end if;
                rx(i) := mosi;                                     
                if cpol = '0' then wait until falling_edge(sclk);  
                else               wait until rising_edge(sclk); end if;
                if i > 0 then miso <= slave_tx(i - 1); end if;    
            end loop;
        else
            for i in W - 1 downto 0 loop
                if cpol = '0' then wait until rising_edge(sclk);   
                else               wait until falling_edge(sclk); end if;
                miso <= slave_tx(i);                              
                if cpol = '0' then wait until falling_edge(sclk);  
                else               wait until rising_edge(sclk); end if;
                rx(i) := mosi;                                      
            end loop;
        end if;
        slave_rx <= rx;
        wait until rising_edge(cs_n_vec(0));
    end process;

    stim : process
        procedure run_mode (m_cpol, m_cpha : in std_logic) is
        begin
            cpol     <= m_cpol;
            cpha     <= m_cpha;
            tx_data  <= PAT_M(W - 1 downto 0);
            slave_tx <= PAT_S(W - 1 downto 0);
            wait for 200 ns;                      
            wait until rising_edge(clk);
            start <= '1';
            wait until rising_edge(clk);
            start <= '0';
            wait until done = '1';
            wait for 50 ns;
            assert rx_data = PAT_S(W - 1 downto 0)
                report "LOI W=" & integer'image(W) & " cpol=" & std_logic'image(m_cpol)
                       & " cpha=" & std_logic'image(m_cpha) & ": master nhan sai"
                severity error;
            assert slave_rx = PAT_M(W - 1 downto 0)
                report "LOI W=" & integer'image(W) & " cpol=" & std_logic'image(m_cpol)
                       & " cpha=" & std_logic'image(m_cpha) & ": slave nhan sai"
                severity error;
            report "PASS W=" & integer'image(W) & " cpol=" & std_logic'image(m_cpol)
                   & " cpha=" & std_logic'image(m_cpha);
            wait for 200 ns;
        end procedure;
    begin
        rst <= '1';
        wait for 100 ns;
        rst <= '0';
        wait for 100 ns;
        run_mode('0', '0');   
        run_mode('0', '1');   
        run_mode('1', '0');   
        run_mode('1', '1');   
        sim_end <= true;
        wait;
    end process;

end sim;