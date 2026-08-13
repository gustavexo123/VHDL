library IEEE;
use IEEE.Std_Logic_1164.all;


entity anflor is
port (
HEX5: out	std_logic_vector(6 downto 0);
HEX4: out	std_logic_vector(6 downto 0);
HEX3: out	std_logic_vector(6 downto 0);
HEX2: out	std_logic_vector(6 downto 0);
HEX1: out	std_logic_vector(6 downto 0);
HEX0: out	std_logic_vector(6 downto 0)
);
end anflor;


architecture arc_circuito3 of anflor is
begin

HEX5(6) <='0';
HEX5(5) <='0';
HEX5(4) <='0';
HEX5(3) <='1';
HEX5(2) <='0';
HEX5(1) <='0';
HEX5(0) <='0';

HEX4(6) <='1';
HEX4(5) <='0';
HEX4(4) <='0';
HEX4(3) <='1';
HEX4(2) <='0';
HEX4(1) <='0';
HEX4(0) <='0';

HEX3(6) <='0';
HEX3(5) <='0';
HEX3(4) <='0';
HEX3(3) <='1';
HEX3(2) <='1';
HEX3(1) <='1';
HEX3(0) <='0';

HEX2(6) <='1';
HEX2(5) <='0';
HEX2(4) <='0';
HEX2(3) <='0';
HEX2(2) <='1';
HEX2(1) <='1';
HEX2(0) <='1';

HEX1(6) <='1';
HEX1(5) <='0';
HEX1(4) <='0';
HEX1(3) <='0';
HEX1(2) <='0';
HEX1(1) <='0';
HEX1(0) <='0';

HEX0(6) <='0';
HEX0(5) <='1';
HEX0(4) <='0';
HEX0(3) <='1';
HEX0(2) <='1';
HEX0(1) <='1';
HEX0(0) <='1';



end arc_circuito3;