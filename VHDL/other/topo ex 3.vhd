library IEEE;
use IEEE.Std_Logic_1164.all;
use IEEE.std_logic_signed.all;

entity usertop is
port(CLOCK_50:in std_logic;
     --CLK_500Hz:in std_logic;
     KEY:in std_logic_vector(3 downto 0);
     SW:in std_logic_vector(17 downto 0);
     LEDR:out std_logic_vector(17 downto 0);
     HEX0,HEX1,HEX2,HEX3,HEX4,HEX5,HEX6,HEX7: out std_logic_vector(6 downto 0));
end usertop;

architecture circuito_exe2 of usertop is

signal mux_out3,mux_out2: std_logic_vector(3 downto 0);

component mux21_4 is
port (
x: in std_logic_vector(3 downto 0);
y: in std_logic_vector(3 downto 0);
sel: in std_logic;
saida: out std_logic_vector(3 downto 0)
);
end component;

component mux21_7 is
port (
x: in std_logic_vector(6 downto 0);
y: in std_logic_vector(6 downto 0);
sel: in std_logic;
saida: out std_logic_vector(6 downto 0)
);
end component;

component decod7seg is
port (C: in std_logic_vector(3 downto 0);
      F: out std_logic_vector(6 downto 0)
      );
end component;

begin

MX4_1_HEX3: mux21_4 port map (SW(15 downto 12),SW(7 downto 4),SW(17),mux_out3(3 downto 0));
MX4_2_HEX2: mux21_4 port map (SW(11 downto 8),SW(3 downto 0),SW(17),mux_out2(3 downto 0));

MX7_1_HEX1: mux21_7 port map ("1000110","0001001",SW(17),HEX0(6 downto 0));
MX7_2_HEX0: mux21_7 port map ("0011100","0001100",SW(17),HEX1(6 downto 0));

DECOD_HEX3: decod7seg port map (mux_out3,HEX3(6 downto 0));
DECOD_HEX2: decod7seg port map (mux_out2,HEX2(6 downto 0));

end circuito_exe2;