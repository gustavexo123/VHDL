library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity ROM3 is
port(
	  address: in std_logic_vector(3 downto 0);
	  output : out std_logic_vector(31 downto 0)
);
end ROM3;

architecture arc_ROM3 of ROM3 is
begin

--"0000" "0001" "0010" "0011" "0100" "0101" "0110" "0111" "1000" "1001" "1010" "1011 "1100" "1101" "1110" "1111"
-- 0      1      2      3      4      5      6      7      8      9      A      B     C      D      E      des


--         HEX7      HEX6     HEX5     HEX4     HEX3     HEX2     HEX1     HEX0               round

output <= "0000"	& "0110" & "1011" & "1111"	& "0001" & "1111" & "1101" & "1001" when address = "0000" else
--         0        6        b        des       1        des      D        9

          "0111"	& "0001" & "0100" & "1100"	& "1111" & "1010" & "1111" & "0010" when address = "0001" else
--         7        1        4        C         des      A        des       2

			 "1111"	& "0000" & "1111" & "1000"	& "0011" & "0100" & "1011" & "1100" when address = "0010" else
--         des       0        des       8        3        4        B        C

			 "1111"	& "0110" & "0111" & "0011"	& "0101" & "1011" & "1111" & "1110" when address = "0011" else
--         des       6       7       3       5       B        des       E

			 "1101"	& "1001" & "1000" & "0100"	& "1111" & "0001" & "0111" & "1111" when address = "0100" else
--         D          9       8        4        des       1        7       des

			 "0010"	& "1111" & "1001" & "0110"	& "1111" & "1110" & "1011" & "0000" when address = "0101" else
--          2        des      9        6          des       E       B       0

			 "1111"	& "0001" & "1111" & "1001"	& "0110" & "1010" & "0011" & "1100" when address = "0110" else
--         des        1       des      9         6        A         3        C			 
			 
			 "1100"	& "0001" & "1011" & "1010"	& "0011" & "1111" & "1111" & "0111" when address = "0111" else
--          C        1         B         A        3       des      des         7

			 "1111"	& "1001" & "1111" & "0110"	& "1101" & "0001" & "0010" & "1110" when address = "1000" else
--         des        9       des       6        D        1        2        E

			 "1111"	& "1100" & "1000" & "0101"	& "0011" & "0111" & "1111" & "1110" when address = "1001" else
--         des       C         8       5        3         7       des       E

			 "0001"	& "0111" & "1111" & "1011"	& "1111" & "1010" & "0101" & "1000" when address = "1010" else
--          1        7        des       B       des       A        5       8

			 "1100"	& "0011" & "1111" & "1111"	& "1011" & "0000" & "1100" & "0110" when address = "1011" else
--         D          3       des      des       B       0        C        6

			 "1111"	& "1000" & "1110" & "1101"	& "1111" & "0100" & "0010" & "0101" when address = "1100" else
--         des        8         E       D       des       4       2        5

			 "0101"	& "1100" & "1101" & "1111"	& "0000" & "1010" & "1111" & "0001" when address = "1101" else
--          5        C       D        des       0       A        des       1

			 "1111"	& "1111" & "0111" & "1011"	& "0100" & "1101" & "1110" & "0000" when address = "1110" else
--         des       des       7      B         4        D        E       0

			 "0000"	& "1011" & "1111" & "0100"	& "0111" & "1111" & "1101" & "0011";
--         0          B       des       4       7        des      D        3
			 
end arc_ROM3;