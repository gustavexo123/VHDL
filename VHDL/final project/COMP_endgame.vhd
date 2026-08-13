library ieee;
use ieee.std_logic_1164.all;
use IEEE.std_logic_arith.all;  
use ieee.std_logic_unsigned.all;

entity COMP_endgame is
    port (
        E0              : in std_logic_vector(3 downto 0);
        end_game        : out std_logic
    );
end COMP_endgame;

architecture behv of COMP_endgame is
begin
    end_game <= '1' when E0 = "0000" else '0';
end behv;


