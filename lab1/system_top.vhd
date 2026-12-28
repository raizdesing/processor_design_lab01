library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity system_top is
    Port (
        clk        : in  STD_LOGIC;
        nrst        : in  STD_LOGIC;
        Enb        : in  STD_LOGIC;
        opcode     : in  STD_LOGIC_VECTOR (3 downto 0);
		  
        Addr1      : in  STD_LOGIC_VECTOR (2 downto 0);
        Addr2      : in  STD_LOGIC_VECTOR (2 downto 0);
        Addr3      : in  STD_LOGIC_VECTOR (2 downto 0);
		  
        Dout       : out STD_LOGIC_VECTOR (7 downto 0);
		  
        flag_zero  : out STD_LOGIC;
        flag_sign  : out STD_LOGIC;
        flag_carry : out STD_LOGIC;
        flag_ovf   : out STD_LOGIC
    );
end system_top;

architecture Structural of system_top is

    -- Control Unit Component Declaration
    component control_unit is
        Port (
            clk     : in  STD_LOGIC;
            nrst     : in  STD_LOGIC;
            Enb     : in  STD_LOGIC;
            opcode  : in  STD_LOGIC_VECTOR (3 downto 0);
				
            mux_sel : out STD_LOGIC_VECTOR (1 downto 0);
            wea     : out STD_LOGIC_VECTOR (0 downto 0);
            reg_en  : out STD_LOGIC;
            alu_op  : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    -- Datapath Top Component Declaration
    component datapath_top is
        Port (
            clk        : in  STD_LOGIC;
				
            Addr1      : in  STD_LOGIC_VECTOR (2 downto 0);
            Addr2      : in  STD_LOGIC_VECTOR (2 downto 0);
            Addr3      : in  STD_LOGIC_VECTOR (2 downto 0);
            mux_sel    : in  STD_LOGIC_VECTOR (1 downto 0);
				
            reg_en     : in  STD_LOGIC;
            reg_clr    : in  STD_LOGIC;
				
            wea        : in  STD_LOGIC_VECTOR (0 downto 0);
            opcode     : in  STD_LOGIC_VECTOR (3 downto 0);
            Dout       : out STD_LOGIC_VECTOR (7 downto 0);
				
            flag_zero  : out STD_LOGIC;
            flag_sign  : out STD_LOGIC;
            flag_carry : out STD_LOGIC;
            flag_ovf   : out STD_LOGIC
        );
    end component;

    -- Internal Control Signals connecting Control Unit -> Datapath
    signal s_mux_sel : STD_LOGIC_VECTOR (1 downto 0);
    signal s_wea     : STD_LOGIC_VECTOR (0 downto 0);
    signal s_reg_en  : STD_LOGIC;
    signal s_alu_op  : STD_LOGIC_VECTOR (3 downto 0);

begin

    -- 1. Finite State Machine Control Unit
    U_CTRL : control_unit
        port map (
            clk     => clk,
            nrst     => rst,
            Enb     => ena,
            opcode  => opcode,
            mux_sel => s_mux_sel,
            wea     => s_wea,
            reg_en  => s_reg_en,
            alu_op  => s_alu_op
        );

    -- 2. Integrated ALU + Block RAM + MUX + Register Datapath
    U_DATAPATH : datapath_top
        port map (
            clk        => clk,
            Addr1      => Addr1,
            Addr2      => Addr2,
            Addr3      => Addr3,
            mux_sel    => s_mux_sel,
            reg_en     => s_reg_en,
            reg_clr    => rst,
            wea        => s_wea,
            opcode     => s_alu_op,
            Dout       => Dout,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

end Structural;