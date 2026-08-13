library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
entity counter_time is port(
    clock: in std_logic;
    R: in std_logic;
    E: in std_logic;
    tempo: out std_logic_vector(3 downto 0);
    tc: out std_logic
);
end counter_time;

architecture bhv of counter_time is
    signal total: std_logic_vector (3 downto 0);
begin
	process(clock, R, E, total)
		begin
			if (R = '1') then
				total <= "1010";
				tc <= '0';
			elsif (clock'event and clock = '1') then
				if (E = '1') then
					total <= total - 1;
					if (total < "0001") then
						tc <= '1';
						total <= "0000";
					else
						tc <= '0';
					end if;
				end if;
			end if;
    end process;
	 tempo <= total;
end bhv;



