library IEEE;
use IEEE.Std_Logic_1164.all;
entity topo is
port (A: in std_logic_vector(2 downto 0);
B: in std_logic_vector(2 downto 0);
Control: in std_logic_vector(1 downto 0);
Out_hex: out std_logic_vector(6 downto 0);
Out_led: out std_logic_vector(3 downto 0)
);
end topo;

architecture arch_topo of topo is

signal F1,F2,F3,F4,ext_mux,ext_sum: std_logic_vector(3 downto 0);

component sum is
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
component decod7seg is
port (C: in std_logic_vector(3 downto 0);
F: out std_logic_vector(6 downto 0)
);
end component;

begin
F1 <= '0' & A;--A
F2 <= A & '0';--2A
F3 <= '0' & B;--B
F4 <= B & '0';--2B

MX: mux port map (F1,F2,F3,F4,Control,ext_mux);
SM: sum port map(F1,ext_mux,ext_sum);
DEC: decod7seg port map(ext_sum,Out_hex);
end arch_topo;