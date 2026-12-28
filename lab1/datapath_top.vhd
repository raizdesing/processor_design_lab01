library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath_top is
    Port (
        clk        : in  STD_LOGIC;
        -- Address inputs
        Addr1      : in  STD_LOGIC_VECTOR (2 downto 0);
        Addr2      : in  STD_LOGIC_VECTOR (2 downto 0);
        Addr3      : in  STD_LOGIC_VECTOR (2 downto 0);
        -- Control signals (driven by Testbench now, Control Unit later)
        mux_sel    : in  STD_LOGIC_VECTOR (1 downto 0);
        Reg_enbl   : in  STD_LOGIC;
        reg_clr    : in  STD_LOGIC;
        wea        : in  STD_LOGIC_VECTOR (0 downto 0);
        opcode     : in  STD_LOGIC_VECTOR (3 downto 0);
        -- Datapath outputs & ALU status flags
        Dout       : out STD_LOGIC_VECTOR (7 downto 0);
        flag_zero  : out STD_LOGIC;
        flag_sign  : out STD_LOGIC;
        flag_carry : out STD_LOGIC;
        flag_ovf   : out STD_LOGIC
    );
end datapath_top;

architecture Structural of datapath_top is

    -- Component Declarations
    component mux4to1_3bit
        Port (
            sel  : in  STD_LOGIC_VECTOR (1 downto 0);
            addr1    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr2    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr3    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr_out : out STD_LOGIC_VECTOR (2 downto 0)
        );
    end component;

    component mbram_model
        Port (
            clka  : in  STD_LOGIC;
            wea   : in  STD_LOGIC_VECTOR (0 downto 0);
            addra : in  STD_LOGIC_VECTOR (2 downto 0);
            dina  : in  STD_LOGIC_VECTOR (7 downto 0);
            douta : out STD_LOGIC_VECTOR (7 downto 0)
        );
    end component;

    component reg_buffer
        generic (N : integer := 8);
        Port (
            clk 		: in  STD_LOGIC;
            en			: in  STD_LOGIC;
            clr 		: in  STD_LOGIC;
            d   		: in  STD_LOGIC_VECTOR (N-1 downto 0);
            q   		: out STD_LOGIC_VECTOR (N-1 downto 0)
        );
    end component;

    component nbit_ALU
        generic (N : INTEGER := 8);
        Port (
            A          : in  STD_LOGIC_VECTOR (N-1 downto 0);
            B          : in  STD_LOGIC_VECTOR (N-1 downto 0);
            op         : in  STD_LOGIC_VECTOR (3 downto 0);
            ALU_out    : out STD_LOGIC_VECTOR (N-1 downto 0);
				
            flag_zero  : out STD_LOGIC;
            flag_sign  : out STD_LOGIC;
            flag_carry : out STD_LOGIC;
            flag_ovf   : out STD_LOGIC
        );
    end component;

    -- Internal interconnect signals
    signal s_ram_addr : STD_LOGIC_VECTOR (2 downto 0);
    signal s_ram_dout : STD_LOGIC_VECTOR (7 downto 0);
    signal s_reg_q    : STD_LOGIC_VECTOR (7 downto 0);
    signal s_alu_out  : STD_LOGIC_VECTOR (7 downto 0);

begin

    -- 1. Address Multiplexer ("01"=Addr1, "10"=Addr2, "11"=Addr3, "00"="000")
    U_MUX : mux4to1_3bit
        port map (
            sel  		=> mux_sel,
            addr1    => Addr1,
            addr2    => Addr2,
            addr3    => Addr3,
            addr_out => s_ram_addr
        );

    -- 2. Xilinx Single-Port Block RAM
    U_BRAM : mbram_model
        port map (
            clka  => clk,
            wea   => wea,
            addra => s_ram_addr,
            dina  => s_alu_out,
            douta => s_ram_dout
        );

    -- 3. Operand A Latching Register
    U_REG_A : reg_buffer
        generic map (N => 8)
        port map (
            clk => clk,
            en  => Reg_enbl,
            clr => reg_clr,
            d   => s_ram_dout,
            q   => s_reg_q
        );

    -- 4. 8-bit ALU (Port A from Register, Port B directly from RAM douta)
    U_ALU : nbit_ALU
        generic map (N => 8)
        port map (
            A          => s_reg_q,
            B          => s_ram_dout,
            op         => opcode,
            ALU_out    => s_alu_out,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

    -- Top-level data output taps RAM douta
    Dout <= s_ram_dout;

end Structural;