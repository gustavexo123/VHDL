library IEEE;
use IEEE.Std_Logic_1164.all;
use IEEE.std_logic_unsigned.all; -- necessário para o +
entity topo is
port (SW: in std_logic_vector(9 downto 0);
HEX0: out std_logic_vector(6 downto 0);
LEDR: out std_logic_vector(3 downto 0);
KEY: in std_logic_vector(1 downto 0);
CLOCK_50: in std_logic);
end topo;

architecture arch_topo of topo is

signal F1,F2,F3,F4,ext_mux,ext_sum,ext_reg: std_logic_vector(3 downto 0);

component somador is
port (A: in std_logic_vector(3 downto 0);
B: in std_logic_vector(3 downto 0);
F: out std_logic_vector(3 downto 0));
end component;
component mux is
port (w: in std_logic_vector(3 downto 0);
x: in std_logic_vector(3 downto 0);
y: in std_logic_vector(3 downto 0);
z: in std_logic_vector(3 downto 0);
sel: in std_logic_vector(1 downto 0);
saida: out std_logic_vector(3 downto 0));
end component;
component registrador is
port (CLK, RST, EN: in std_logic;
D: in std_logic_vector(3 downto 0);
Q: out std_logic_vector(3 downto 0));
end component;
component decod7seg is
port (C: in std_logic_vector(3 downto 0);
F: out std_logic_vector(6 downto 0));
end component;

begin
F1 <= '0' & SW(2 downto 0);--A
F2 <=  SW(2 downto 0)& '0';--2A
F3 <= '0' & SW(6 downto 4);--B
F4 <= SW(6 downto 4) & '0';--2B
LEDR(3 downto 0) <= ext_reg;

MX: mux port map (F1,F2,F3,F4,SW(9 downto 8),ext_mux);
SM: somador port map(F1,ext_mux,ext_sum);
REG: registrador port map(CLOCK_50,KEY(0),KEY(1),ext_sum,ext_reg);
DEC: decod7seg port map(ext_reg,HEX0(6 downto 0));

end arch_topo;