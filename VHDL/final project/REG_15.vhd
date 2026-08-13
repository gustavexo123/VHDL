library ieee;
use ieee.std_logic_1164.all;

entity REG_15 is port (
    CLK, RST, EN: in std_logic;
    ENTRADA: in std_logic_vector(14 downto 0);
    SAIDA: out std_logic_vector(14 downto 0)
);
end REG_15;

architecture behv of REG_15 is
begin
    process(CLK, ENTRADA, RST, EN)
    begin
        if RST = '1' then
            SAIDA <= "000000000000000";--mudei pra bater os bits, oq o resset faz?
        elsif (CLK'event and CLK = '1' and EN = '1') then
            SAIDA <= ENTRADA;
        end if;
    end process;
end behv;



