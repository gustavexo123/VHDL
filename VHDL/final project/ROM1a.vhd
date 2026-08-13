library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM1a is
port(
	  address: in std_logic_vector(3 downto 0);
	  output : out std_logic_vector(14 downto 0)
);
end ROM1a;

architecture arc_ROM1a of ROM1a is
begin

--            switches 0 a 14
--            EDCBA9876543210                 round
output <=    "010000001000011" when address = "0000" else --ROM1 possui os valores 6, 1 e D no round 0.
--            EDCBA9876543210                 
		     "001010010010000" when address = "0001" else
--            EDCBA9876543210                 
			 "001100100010000" when address = "0010" else
--            EDCBA9876543210                 
			 "100100010100000" when address = "0011" else
--            EDCBA9876543210                 
			 "010001100000010" when address = "0100" else
--            EDCBA9876543210                 
			 "100000001000101" when address = "0101" else
--            EDCBA9876543210                 
			 "001001000001010" when address = "0110" else
--		here  EDCBA9876543210
			 "001110000001000" when address = "0111" else
--			  EDCBA9876543210
			 "100001001000100" when address = "1000" else
--			  EDCBA9876543210
			 "100000110001000" when address = "1001" else
--			  EDCBA9876543210
			 "000110000100010" when address = "1010" else
--			  EDCBA9876543210
			 "011100000001000" when address = "1011" else
--			  EDCBA9876543210
			 "010000100010100" when address = "1100" else
--			  EDCBA9876543210
			 "000010000100011" when address = "1101" else
--			  EDCBA9876543210
			 "110000010000001" when address = "1110" else
--			  EDCBA9876543210
			 "000100010011000";
			 
end arc_ROM1a;