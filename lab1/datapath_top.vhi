
-- VHDL Instantiation Created from source file datapath_top.vhd -- 10:06:42 11/13/2026
--
-- Notes: 
-- 1) This instantiation template has been automatically generated using types
-- std_logic and std_logic_vector for the ports of the instantiated module
-- 2) To use this template to instantiate this entity, cut-and-paste and then edit

	COMPONENT datapath_top
	PORT(
		clk : IN std_logic;
		Addr1 : IN std_logic_vector(2 downto 0);
		Addr2 : IN std_logic_vector(2 downto 0);
		Addr3 : IN std_logic_vector(2 downto 0);
		mux_sel : IN std_logic_vector(1 downto 0);
		reg_en : IN std_logic;
		reg_clr : IN std_logic;
		wea : IN std_logic_vector(0 to 0);
		opcode : IN std_logic_vector(3 downto 0);          
		Dout : OUT std_logic_vector(7 downto 0);
		flag_zero : OUT std_logic;
		flag_sign : OUT std_logic;
		flag_carry : OUT std_logic;
		flag_ovf : OUT std_logic
		);
	END COMPONENT;

	Inst_datapath_top: datapath_top PORT MAP(
		clk => ,
		Addr1 => ,
		Addr2 => ,
		Addr3 => ,
		mux_sel => ,
		reg_en => ,
		reg_clr => ,
		wea => ,
		opcode => ,
		Dout => ,
		flag_zero => ,
		flag_sign => ,
		flag_carry => ,
		flag_ovf => 
	);


