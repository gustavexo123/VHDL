library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity COMP_erros is
    port (
        E0           : in std_logic_vector(14 downto 0);
        E1           : in std_logic_vector(14 downto 0);
        erros        : out std_logic_vector(2 downto 0)
    );
end COMP_erros;

architecture behv of COMP_erros is
begin
    process(E0, E1)
        variable S : std_logic_vector(3 downto 0);
    begin
        S := "0000";
        
        for i in 0 to 14 loop
            if (E0(i) xor E1(i)) = '1' then
                S := S + 1; 
            end if;
        end loop;
        
        if S > "0111" then
            erros <= "111";
        else
            erros <= S(2 downto 0);
        end if;
    end process;
end behv;


