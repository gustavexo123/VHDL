library IEEE;
use IEEE.Std_Logic_1164.all;
entity mux41_1 is
port (w: in std_logic;
x: in std_logic;
y: in std_logic;
z: in std_logic;
sel: in std_logic_vector(1 downto 0);
saida: out std_logic);
end mux41_1;
architecture arch_log of mux41_1 is
begin
saida <= w when sel = "00" else
x when sel = "01" else
y when sel = "10" else
z;
end arch_log;


