
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity clockgen is
port( clk_50MHz: in std_logic;
	clk_1Hz, clk_10Hz, clk_500Hz: out std_logic	);
end clockgen;

architecture rtl of clockgen is
    signal ct1, ct10, ct500: std_logic_vector(27 downto 0) := x"0000000";
    signal clk_1Hz_s, clk_10Hz_s, clk_500Hz_s: std_logic := '0'; 
begin
    clk_1Hz <= clk_1Hz_s;
    clk_10Hz <= clk_10Hz_s;
    clk_500Hz <= clk_500Hz_s;
    process(clk_50MHz)
    begin
        if clk_50MHz'event and clk_50MHz = '1' then
            if ct1 = x"17D783F" then -- x"000000F" then -- Count up to 24999999
                clk_1Hz_s <= not clk_1Hz_s;
                ct1 <= x"0000000";
            else
                ct1 <= ct1 + '1';
            end if;
            if ct10 = x"026259F" then -- x"0000007" then -- Count up to 2499999
                clk_10Hz_s <= not clk_10Hz_s;
                ct10 <= x"0000000";
            else
                ct10 <= ct10 + '1';
            end if;
            if ct500 = x"000C34F" then -- x"000001F" then -- Count up to 49999
                clk_500Hz_s <= not clk_500Hz_s;
                ct500 <= x"0000000";
            else
                ct500 <= ct500 + '1';
            end if;
        end if;
    end process;
end rtl;
    