
library ieee;
use ieee.std_logic_1164.all;

entity topoWithClock is
port( KEY: in std_logic_vector(3 downto 0);
    CLOCK_50: in std_logic;
    SW: in std_logic_vector(17 downto 0);
    LEDR: out std_logic_vector(17 downto 0);
    HEX0,HEX1,HEX2,HEX3,HEX4,HEX5,HEX6,HEX7 : out std_logic_vector(6 downto 0) );
end topoWithClock;

architecture rtl of topoWithClock is

    signal CLK_1Hz,CLK_10Hz,CLK_500Hz: std_logic;

    -- My top level component:
    component  topo is
port(
    CLOCK_50: in std_logic;
    CLK_500Hz: in std_logic;
    KEY: in std_logic_vector(1 downto 0);
    SW: in std_logic_vector(17 downto 0);
    HEX0, HEX1, HEX2, HEX3, HEX4, HEX5, HEX6, HEX7: out std_logic_vector(6 downto 0);
    LEDR: out std_logic_vector(15 downto 0)
);    
end component;
    
    -- Clock generator:
    component clockgen is
    port( clk_50MHz: in std_logic;
    	  clk_1Hz, clk_10Hz, clk_500Hz: out std_logic );
    end component;

begin
    
    comp885: topo port map ( CLOCK_50 => CLOCK_50, CLK_500HZ => CLK_500HZ, KEY => KEY(1 downto 0), SW => SW(17 downto 0), HEX0 => HEX0(6 downto 0), HEX1 => HEX1(6 downto 0), HEX2 => HEX2(6 downto 0), HEX3 => HEX3(6 downto 0), HEX4 => HEX4(6 downto 0), HEX5 => HEX5(6 downto 0), HEX6 => HEX6(6 downto 0), HEX7 => HEX7(6 downto 0), LEDR => LEDR(15 downto 0) );
    
    comp995: clockgen port map (CLOCK_50, CLK_1Hz, CLK_10Hz, CLK_500Hz);

end rtl;

    