library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM2a is
port(
	  address: in std_logic_vector(3 downto 0);
	  output : out std_logic_vector(14 downto 0)
);
end ROM2a;

architecture arc_ROM2a of ROM2a is
begin

--            switches 0 a 14
--            EDCBA9876543210                 round
output <=    "010100001000011" when address = "0000" else --ROM1 possui os valores 6, 1 e D no round 0.
--            EDCBA9876543210                 
		     "001010010010010" when address = "0001" else
--            EDCBA9876543210                 
			 "001100100010010" when address = "0010" else
--            EDCBA9876543210                 
			 "100100010101000" when address = "0011" else
--            EDCBA9876543210                 
			 "010001100010010" when address = "0100" else
--            EDCBA9876543210                 
			 "100100001000101" when address = "0101" else
--            EDCBA9876543210                 
			 "001001001001010" when address = "0110" else
--		      EDCBA9876543210
			 "001110010001000" when address = "0111" else
--			  EDCBA9876543210
			 "110001001000100" when address = "1000" else
--			  EDCBA9876543210
			 "100000110101000" when address = "1001" else
--			  EDCBA9876543210
			 "000110010100010" when address = "1010" else
--			  EDCBA9876543210
			 "011100001001000" when address = "1011" else
--			  EDCBA9876543210
			 "110000100010100" when address = "1100" else
--			  EDCBA9876543210
			 "010010000100011" when address = "1101" else
--			  EDCBA9876543210
			 "110000010010001" when address = "1110" else
--			  EDCBA9876543210
			 "000100010011001";
			 
end arc_ROM2a;