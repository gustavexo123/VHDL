library ieee;
use ieee.std_logic_1164.all;

entity REG_4 is port (
    CLK, RST, EN: in std_logic;
    ENTRADA: in std_logic_vector(3 downto 0);
    SAIDA: out std_logic_vector(3 downto 0)
);
end REG_4;

architecture behv of REG_4 is
begin
    process(CLK, ENTRADA, RST, EN)
    begin
        if RST = '1' then
            SAIDA <= "0000";
        elsif (CLK'event and CLK = '1' and EN = '1') then
            SAIDA <= ENTRADA;
        end if;
    end process;
end behv;



