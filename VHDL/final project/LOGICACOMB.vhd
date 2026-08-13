library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_arith.all;  
use ieee.std_logic_unsigned.all;

entity LOGICACOMB is
    port (
        R            : in std_logic_vector(3 downto 0);
        B            : in std_logic_vector(3 downto 0);
        L            : in std_logic_vector(1 downto 0);
        POINTS       : out std_logic_vector(7 downto 0)
    );
end LOGICACOMB;

architecture behv of LOGICACOMB is
    signal O  :std_logic_vector(6 downto 0);
    signal P  :std_logic_vector(4 downto 0);
    signal Q  :std_logic_vector(1 downto 0);
	 signal zzz:std_logic_vector(6 downto 0);
begin
    O <= L & "00000";
    P <= B(3 downto 1) & "00";
    Q <= R(3 downto 2);

zzz <= O+P+Q;
POINTS <= '0' & zzz;
end behv;



