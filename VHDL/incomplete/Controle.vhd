entity Controle is port(c, Tm, clock, reset: in std_logic; Tc, Tw: out std_logic); end;
architecture A of Controle is
	type STATES is (Init, Wai, Count);
	signal EA, PE: STATES;
begin
	process (clock, reset)
	begin
	if reset= '1' then
		EA <= Init;
	elsif clock'event and clock='1' then
		EA <= PE;
	end if;
end process;

process(EA, c, Tm)
begin
		case EA is
			when Init =>	Tc <='1', Tw <= '0';
								PE <= Wai;
			when Wai=>		Tc <='0', Tw <= '0';
								if Tm = '0' then  
								PE<=Init; 
								else
								    if c='1' then 
									 PE<=Count; 
									 else
								    PE <= Wai;
								    end if;
								end if;
			when Count=>	Tc <='0', Tw <= '1';
								PE <= Wai;
		end case;
	end process;
end A;