library ieee;
use ieee.std_logic_1164.all;

entity Counter_round is port(
    clock: in std_logic;
    R: in std_logic;        -- era reset
    E: in std_logic;        -- era enable
    Q: out std_logic_vector(3 downto 0);  -- era contagem
    tc: out std_logic       -- era end_round
);
end Counter_round;

architecture bhv of Counter_round is
    type STATES is (E0, E1, E2, E3, E4, E5, E6, E7, E8, E9, E10, E11, E12, E13, E14, E15);
    signal EA, PE: STATES := E0;
begin
    P1: process(clock, R)
    begin
        if R='1' then        -- era reset
            EA <= E0;
        elsif clock'event and clock='1' then
            EA <= PE;
        end if;
    end process;

    P2: process(EA, E)       -- era enable
    begin
        -- Valor padrão para tc
        tc <= '0';           -- era end_round
        
        case EA is
            when E0 =>
                Q <= "0000"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E1;
                else
                    PE <= E0;
                end if;
                
            when E1 =>
                Q <= "0001"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E2;
                else
                    PE <= E1;
                end if;
                
            when E2 =>
                Q <= "0010"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E3;
                else
                    PE <= E2;
                end if;
                
            when E3 =>
                Q <= "0011"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E4;
                else
                    PE <= E3;
                end if;
                
            when E4 =>
                Q <= "0100"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E5;
                else
                    PE <= E4;
                end if;
                
            when E5 =>
                Q <= "0101"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E6;
                else
                    PE <= E5;
                end if;
                
            when E6 =>
                Q <= "0110"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E7;
                else
                    PE <= E6;
                end if;
                
            when E7 =>
                Q <= "0111"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E8;
                else
                    PE <= E7;
                end if;
                
            when E8 =>
                Q <= "1000"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E9;
                else
                    PE <= E8;
                end if;
                
            when E9 =>
                Q <= "1001"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E10;
                else
                    PE <= E9;
                end if;
                
            when E10 =>
                Q <= "1010"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E11;
                else
                    PE <= E10;
                end if;
                
            when E11 =>
                Q <= "1011"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E12;
                else
                    PE <= E11;
                end if;
                
            when E12 =>
                Q <= "1100"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E13;
                else
                    PE <= E12;
                end if;
                
            when E13 =>
                Q <= "1101"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E14;
                else
                    PE <= E13;
                end if;
                
            when E14 =>
                Q <= "1110"; -- era contagem
                if E = '1' then  -- era enable
                    PE <= E15;
                else
                    PE <= E14;
                end if;
                
            when E15 =>
                Q <= "1111"; -- era contagem
                tc <= '1';   -- era end_round - Ativa tc quando chega em 15 (1111)
                if E = '1' then  -- era enable
                    PE <= E0;  -- Volta para 0
                else
                    PE <= E15;
                end if;
        end case;
    end process;
end bhv;



