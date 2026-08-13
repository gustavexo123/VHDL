library IEEE;
use IEEE.Std_Logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity subtracao is
    port (
        A: in std_logic_vector(3 downto 0);
        B: in std_logic_vector(2 downto 0);
        F: out std_logic_vector(3 downto 0)
    );
end subtracao;

architecture circuito of subtracao is
begin
    F <= "0000" when A < B else A - B;
end circuito;

