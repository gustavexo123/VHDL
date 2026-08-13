library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_unsigned.all;

entity datapath is
port(
	-- Entradas de dados
	clk: in std_logic;
	SW: in std_logic_vector(17 downto 0);
	
	-- Entradas de controle
	R1, R2, E1, E2, E3, E4, E5: in std_logic;
	
	-- Saídas de dados
	hex0, hex1, hex2, hex3, hex4, hex5, hex6, hex7: out std_logic_vector(6 downto 0);
	ledr: out std_logic_vector(15 downto 0);
	
	-- Saídas de status
	end_game, end_time, end_round, end_FPGA: out std_logic
);
end entity;

architecture arc of datapath is
---------------------------SIGNALS-----------------------------------------------------------
--contadores
signal tempo, X: std_logic_vector(3 downto 0);-- := "0000";
--FSM_clock
signal CLK_1Hz, CLK_050Hz, CLK_033Hz, CLK_025Hz, CLK_020Hz: std_logic;
--Logica combinacional
signal RESULT: std_logic_vector(7 downto 0);
--Registradores
signal SEL: std_logic_vector(3 downto 0);-- := "0000";
signal USER: std_logic_vector(14 downto 0) := (others => '0');
signal Bonus, Bonus_reg: std_logic_vector(3 downto 0);-- := "1111";
--ROMs
signal CODE_aux: std_logic_vector(14 downto 0) := (others => '0');
signal CODE: std_logic_vector(31 downto 0) := (others => '0');
--COMP
signal erros: std_logic_vector(2 downto 0);-- := "000"; -- mudei pra 3 bits, n entendi pq tava assm
--signal erro_numerico : std_logic_vector(3 downto 0);
--NOR enables displays
signal E23, E25, E12: std_logic;

--signals implícitos--


--dec termometrico
signal stermoround, stermobonus, andtermo: std_logic_vector(15 downto 0);
--decoders HEX 7-0
signal sdecod7, sdec7, sdecod6, sdec6, sdecod5, sdecod4, sdec4, sdecod3, sdecod2, sdec2, sdecod1, sdecod0, sdec0: std_logic_vector(6 downto 0);
signal smuxhex7, smuxhex6, smuxhex5, smuxhex4, smuxhex3, smuxhex2, smuxhex1, smuxhex0: std_logic_vector(6 downto 0);
signal edec2, edec0: std_logic_vector(3 downto 0);
--saida ROMs
signal srom0, srom1, srom2, srom3: std_logic_vector(31 downto 0);
signal srom0a, srom1a, srom2a, srom3a: std_logic_vector(14 downto 0);
--FSM_clock
signal E2orE3: std_logic;
---------------------------COMPONENTS-----------------------------------------------------------
component counter_time is 
port(
	R, E, clock: in std_logic;
	tempo: out std_logic_vector(3 downto 0);
	tc: out std_logic
);
end component;

component counter_round is
port(
	R, E, clock: in std_logic;
	Q: out std_logic_vector(3 downto 0);
	tc: out std_logic
);
end component;

component decoder_termometrico is
 port(
	X: in  std_logic_vector(3 downto 0);
	S: out std_logic_vector(15 downto 0)
);
end component;

component FSM_clock_de2 is
port(
	reset, E: in std_logic;
	clock: in std_logic;
	CLK_1Hz, CLK_050Hz, CLK_033Hz, CLK_025Hz, CLK_020Hz: out std_logic
);
end component;

component FSM_clock_emu is
port(
	reset, E: in std_logic;
	clock: in std_logic;
	CLK_1Hz, CLK_050Hz, CLK_033Hz, CLK_025Hz, CLK_020Hz: out std_logic
);
end component;

component dec7seg is
port(
	C: in std_logic_vector(3 downto 0);
	F: out std_logic_vector(6 downto 0)
 );
end component;

component d_code is
port(
	C: in std_logic_vector(3 downto 0);
	F: out std_logic_vector(6 downto 0)
 );
end component;

component mux21_7 is
port(
	x, y: in std_logic_vector(6 downto 0);
	sel: in std_logic;
	saida: out std_logic_vector(6 downto 0)
);
end component;

component mux21_16 is
port(
	x, y: in std_logic_vector(15 downto 0);
	sel: in std_logic;
	saida: out std_logic_vector(15 downto 0)
);
end component;

component mux41_1 is
port(
	w, x, y, z: in std_logic;
	sel: in std_logic_vector(1 downto 0);
	saida: out std_logic
);
end component;

component mux41_15 is
port(
	w, x, y, z: in std_logic_vector(14 downto 0);
	sel: in std_logic_vector(1 downto 0);
	saida: out std_logic_vector(14 downto 0)
);
end component;

component mux41_32 is
port(
	w, x, y, z: in std_logic_vector(31 downto 0);
	sel: in std_logic_vector(1 downto 0);
	saida: out std_logic_vector(31 downto 0)
);
end component;

component REG_4 is 
port(
	CLK, RST, EN: in std_logic;
	ENTRADA: in std_logic_vector(3 downto 0);
	SAIDA: out std_logic_vector(3 downto 0) 
);
end component;

component REG_15 is 
port(
	CLK, RST, EN: in std_logic;
	ENTRADA: in std_logic_vector(14 downto 0);
	SAIDA: out std_logic_vector(14 downto 0) 
);
end component;

component REG_4_rst_alt is 
port(
	CLK, RST, EN: in std_logic;
	ENTRADA: in std_logic_vector(3 downto 0);
	SAIDA: out std_logic_vector(3 downto 0) 
);
end component;

component COMP_erros is
port(
	E0, E1: in std_logic_vector(14 downto 0);
	erros: out std_logic_vector(2 downto 0)
);
end component;

component COMP_endgame is
port(
	E0: in std_logic_vector(3 downto 0);
	end_game: out std_logic
);
end component;

component subtracao is
port(
	A: in std_logic_vector(3 downto 0);
	B: in std_logic_vector(2 downto 0);
	F: out std_logic_vector(3 downto 0)
);
end component;

component LOGICACOMB is 
port(
	R, B: in std_logic_vector(3 downto 0);
	L: in std_logic_vector(1 downto 0);
	POINTS: out std_logic_vector(7 downto 0)
);
end component;

component ROM0 is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(31 downto 0)
);
end component;

component ROM1 is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(31 downto 0)
);
end component;

component ROM2 is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(31 downto 0)
);
end component;

component ROM3 is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(31 downto 0)
);
end component;

component ROM0a is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(14 downto 0)
);
end component;

component ROM1a is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(14 downto 0)
);
end component;

component ROM2a is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(14 downto 0)
);
end component;

component ROM3a is
port(
	address: in std_logic_vector(3 downto 0);
	output : out std_logic_vector(14 downto 0)
);
end component;

-- Somadores bit a bit
--component bit_sum is
--    port (
--        entrada : in  std_logic_vector(14 downto 0);
--        soma    : out std_logic_vector(3 downto 0)
--    );
--end component;


-- COMEÇO DO CODIGO ---------------------------------------------------------------------------------------

begin
    E2orE3 <= E2 or E3;
    E23 <= not(E2 or E3);
    E25 <= not(E2 or E5);
    E12 <= not(E1 or E2);
    
    andtermo <= stermoround and (not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1 & not E1);

    edec2 <= "00" & SEL(3 downto 2);
    edec0 <= "00" & SEL(1 downto 0);
    
    hex7 <= smuxhex7 or (E25 & E25 & E25 & E25 & E25 & E25 & E25);
    hex6 <= smuxhex6 or (E25 & E25 & E25 & E25 & E25 & E25 & E25);
    hex5 <= smuxhex5 or (E23 & E23 & E23 & E23 & E23 & E23 & E23);
    hex4 <= smuxhex4 or (E23 & E23 & E23 & E23 & E23 & E23 & E23);
    hex3 <= smuxhex3 or (E12 & E12 & E12 & E12 & E12 & E12 & E12);
    hex2 <= smuxhex2 or (E12 & E12 & E12 & E12 & E12 & E12 & E12);
    hex1 <= smuxhex1 or (E12 & E12 & E12 & E12 & E12 & E12 & E12);
    hex0 <= smuxhex0 or (E12 & E12 & E12 & E12 & E12 & E12 & E12);
    
---------------------------FSM_clock--------------------------------------
freq_de2: FSM_clock_de2 port map(R1, E2orE3, clk, CLK_1Hz, CLK_050Hz, CLK_033Hz, CLK_025Hz, CLK_020Hz); -- Para usar na placa DE2
--i_freq_emu: FSM_clock_emu port map(R1, E2orE3, clk, CLK_1Hz, CLK_050Hz, CLK_033Hz, CLK_025Hz, CLK_020Hz); -- Para usar no emulador
i_counter_time: counter_time port map(R1, E3, CLK_1Hz, tempo, end_time);
i_counter_round: counter_round port map(R2, E4, clk, X, end_round);
i_decoder_termometrico1: decoder_termometrico port map(Bonus_reg, stermobonus);
i_decoder_termometrico2: decoder_termometrico port map(X, stermoround);
i_mux_led: mux21_16 port map(andtermo, stermobonus, SW(17),LEDR(15 downto 0));
i_hex7_d_code: d_code port map(CODE(31 downto 28), sdecod7);
i_hex6_d_code: d_code port map(CODE(27 downto 24), sdecod6);
i_hex5_d_code: d_code port map(CODE(23 downto 20), sdecod5);
i_hex4_d_code: d_code port map(CODE(19 downto 16), sdecod4);
i_hex3_d_code: d_code port map(CODE(15 downto 12), sdecod3);
i_hex2_d_code: d_code port map(CODE(11 downto 8), sdecod2);
i_hex1_d_code: d_code port map(CODE(7 downto 4), sdecod1);
i_hex0_d_code: d_code port map(CODE(3 downto 0), sdecod0);
i_hex7_dec7seg: dec7seg port map(RESULT(7 downto 4), sdec7);
i_hex6_dec7seg: dec7seg port map(RESULT(3 downto 0), sdec6);
i_hex4_dec7seg: dec7seg port map(Tempo, sdec4);
i_hex2_dec7seg: dec7seg port map(edec2, sdec2);
i_hex0_dec7seg: dec7seg port map(edec0, sdec0);
i_hex7_mux: mux21_7 port map(sdecod7, sdec7,E5 ,smuxhex7);
i_hex6_mux: mux21_7 port map(sdecod6, sdec6,E5 ,smuxhex6);
i_hex5_mux: mux21_7 port map(sdecod5, "0000111",E3 ,smuxhex5);
i_hex4_mux: mux21_7 port map(sdecod4, sdec4,E3 ,smuxhex4);
i_hex3_mux: mux21_7 port map(sdecod3, "1000110",E1 ,smuxhex3);
i_hex2_mux: mux21_7 port map(sdecod2, sdec2,E1 ,smuxhex2);
i_hex1_mux: mux21_7 port map(sdecod1, "1000111",E1 ,smuxhex1);
i_hex0_mux: mux21_7 port map(sdecod0, sdec0,E1 ,smuxhex0);
i_REG_4: REG_4 port map(clk, R2, E1, SW(3 downto 0), SEL);
i_REG_15: REG_15 port map(clk, R2, E3,SW(14 downto 0) , USER);
i_REG_4_rst_alt: REG_4_rst_alt port map(clk, R2, E4, Bonus, Bonus_reg);
i_COMP_erros: COMP_erros port map(CODE_aux, USER, erros);
i_COMP_endgame: COMP_endgame port map(Bonus_reg, end_game);
i_subtracao: subtracao port map(Bonus_reg, erros, Bonus);
i_LOGICACOMB: LOGICACOMB port map(X, Bonus_reg, SEL(1 downto 0), RESULT);
i_ROM0: ROM0 port map(X, srom0);
i_ROM1: ROM1 port map(X, srom1);
i_ROM2: ROM2 port map(X, srom2);
i_ROM3: ROM3 port map(X, srom3);
i_ROM0a: ROM0a port map(X, srom0a);
i_ROM1a: ROM1a port map(X, srom1a);
i_ROM2a: ROM2a port map(X, srom2a);
i_ROM3a: ROM3a port map(X, srom3a);
i_mux41_1: mux41_1 port map(CLK_020Hz, CLK_025Hz, CLK_033Hz, CLK_050Hz, SEL(1 downto 0), end_FPGA);
i_mux41_15: mux41_15 port map(srom0a, srom1a, srom2a, srom3a, SEL(3 downto 2), CODE_aux);
i_mux41_32: mux41_32 port map(srom0, srom1, srom2, srom3, SEL(3 downto 2), CODE);

end arc;



