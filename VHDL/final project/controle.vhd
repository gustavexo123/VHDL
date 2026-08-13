library ieee;
use ieee.std_logic_1164.all;

entity Controle is 
    port(
        enter, reset, clock: in std_logic;
        end_FPGA, end_game, end_time, end_round: in std_logic;
        R1, R2, E1, E2, E3, E4, E5: out std_logic
    );
end Controle;

architecture arc of Controle is
    type STATES is (init, setup, play_fpga, play_user, count_round, check, result, wai);
    signal EA, PE: STATES := init;
begin
    -- PROCESSO DE ATUALIZAÇÃO DE ESTADO
    process (clock, reset)
    begin
        if reset = '1' then
            EA <= init;
        elsif clock'event and clock = '1' then
            EA <= PE;
        end if;
    end process;

    -- PROCESSO DE LÓGICA DE ESTADO
    process(EA, enter, end_FPGA, end_game, end_time, end_round)
    begin
        case EA is
            when init =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '0';
                R1 <= '1';
                R2 <= '1';
                PE <= setup;
                
            when setup =>
					 E1 <= '1';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '0';
                R1 <= '0';
                R2 <= '0';
                if enter = '1' then  
                    PE <= play_fpga;
                else
                    PE <= setup; 
                end if;
                
            when play_fpga =>
					 E1 <= '0';
					 E2 <= '1';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '0';
                R1 <= '0';
                R2 <= '0';
                if end_FPGA = '1' then  
                    PE <= play_user;
					 else
						  PE <= play_fpga;
                end if;
            
            when play_user =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '1';
				 	 E4 <= '0';
					 E5 <= '0';
                R1 <= '0';
                R2 <= '0';
                if enter = '1' then
                    PE <= count_round;
                elsif end_time = '1' then
                    PE <= result;
                  else
                    PE <= play_user;
                end if;
                
            when count_round =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '1';
					 E5 <= '0';
                R1 <= '0';
                R2 <= '0';
					 
                PE <= check;
                
            when check =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '0';
                R1 <= '0';
                R2 <= '0';
                if end_round = '1' or end_game = '1' then
                    PE <= result;
                else
                    PE <= wai;
                end if;
                
            when result =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '1';
                R1 <= '0';
                R2 <= '0';
                if enter = '1' then
                    PE <= init;
					 else
					     PE <= result;
                end if;
                
            when wai =>
					 E1 <= '0';
					 E2 <= '0';
				 	 E3 <= '0';
				 	 E4 <= '0';
					 E5 <= '1';
                R1 <= '1';
                R2 <= '0';
                if enter = '1' then
                    PE <= play_fpga;
					 else
					     PE <= wai;
                end if;
        end case;
    end process;
end arc;



