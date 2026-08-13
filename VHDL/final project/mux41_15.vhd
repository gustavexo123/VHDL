library IEEE;
use IEEE.Std_Logic_1164.all;
entity mux41_15 is
port (w: in std_logic_vector(14 downto 0);
x: in std_logic_vector(14 downto 0);
y: in std_logic_vector(14 downto 0);
z: in std_logic_vector(14 downto 0);
sel: in std_logic_vector(1 downto 0);
saida: out std_logic_vector(14 downto 0));
end mux41_15;
architecture arch_log of mux41_15 is
begin
saida <= w when sel = "00" else
x when sel = "01" else
y when sel = "10" else
z;
end arch_log;



