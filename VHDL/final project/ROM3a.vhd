library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM3a is
port(
	  address: in std_logic_vector(3 downto 0);
	  output : out std_logic_vector(14 downto 0)
);
end ROM3a;

architecture arc_ROM3a of ROM3a is
begin
--            switches 0 a 14
--            EDCBA9876543210                 round
output <=    "010101001000011" when address = "0000" else --ROM1 possui os valores 6, 1 e D no round 0.
--            EDCBA9876543210                 
		     "001010010010110" when address = "0001" else
--            EDCBA9876543210                 
			 "001100100011001" when address = "0010" else
--            EDCBA9876543210                 
			 "100100011101000" when address = "0011" else
--            EDCBA9876543210                 
			 "010001110010010" when address = "0100" else
--            EDCBA9876543210                 
			 "100101001000101" when address = "0101" else
--            EDCBA9876543210                 
			 "001011001001010" when address = "0110" else
--		      EDCBA9876543210
			 "001110010001010" when address = "0111" else
--			  EDCBA9876543210
			 "110001001000110" when address = "1000" else
--			  EDCBA9876543210
			 "101000110101000" when address = "1001" else
--			  EDCBA9876543210
			 "000110110100010" when address = "1010" else
--			  EDCBA9876543210
			 "011100001001001" when address = "1011" else
--			  EDCBA9876543210
			 "110000100110100" when address = "1100" else
--			  EDCBA9876543210
			 "011010000100011" when address = "1101" else
--			  EDCBA9876543210
			 "110100010010001" when address = "1110" else
--			  EDCBA9876543210
			 "010100010011001";
			 
end arc_ROM3a;