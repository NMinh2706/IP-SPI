entity tb_spim_all is
end tb_spim_all;

architecture sim of tb_spim_all is
begin
    t8  : entity work.tb_spim_core generic map (W => 8);
    t16 : entity work.tb_spim_core generic map (W => 16);
end sim;