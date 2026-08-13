library IEEE;
use IEEE.Std_Logic_1164.all;

entity mux21_7 is

port (
x: in std_logic_vector(6 downto 0);
y: in std_logic_vector(6 downto 0);
sel: in std_logic;
saida: out std_logic_vector(6 downto 0)
);

end mux21_7 ;

architecture circuito of mux21_7  is
begin
saida <= x when sel = '0' else
 y;
end circuito;


