
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity datapath_mem_write_external is
    Port (
        clk        : in  STD_LOGIC;

        -- Address inputs
        Addr1      : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr2      : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr3      : in  STD_LOGIC_VECTOR(2 downto 0);

        -- Control unit signals
        mux_sel    : in  STD_LOGIC_VECTOR(1 downto 0);
        Reg_enbl   : in  STD_LOGIC;
        reg_clr    : in  STD_LOGIC;
        wea        : in  STD_LOGIC_VECTOR(0 downto 0);
        opcode     : in  STD_LOGIC_VECTOR(3 downto 0);

        -- External memory write unit signals
        wea_ew     	: in  STD_LOGIC_VECTOR(0 downto 0);
        ew_data_out  : in  STD_LOGIC_VECTOR(7 downto 0);
        ew_addr_out 	: in  STD_LOGIC_VECTOR(2 downto 0);
        ew_enbl    	: in  STD_LOGIC_VECTOR(0 downto 0);

        -- Datapath outputs and ALU flags
        Dout       : out STD_LOGIC_VECTOR(7 downto 0);
        flag_zero  : out STD_LOGIC;
        flag_sign  : out STD_LOGIC;
        flag_carry : out STD_LOGIC;
        flag_ovf   : out STD_LOGIC
    );
end datapath_mem_write_external;

architecture Structural of datapath_mem_write_external is

    -- Component declarations

    component mux4to1_3bit
        Port (
            sel      : in  STD_LOGIC_VECTOR(1 downto 0);
            addr1    : in  STD_LOGIC_VECTOR(2 downto 0);
            addr2    : in  STD_LOGIC_VECTOR(2 downto 0);
            addr3    : in  STD_LOGIC_VECTOR(2 downto 0);
            addr_out : out STD_LOGIC_VECTOR(2 downto 0)
        );
    end component;

    component mbram_model
        Port (
            clka  : in  STD_LOGIC;
            wea   : in  STD_LOGIC_VECTOR(0 downto 0);
            addra : in  STD_LOGIC_VECTOR(2 downto 0);
            dina  : in  STD_LOGIC_VECTOR(7 downto 0);
            douta : out STD_LOGIC_VECTOR(7 downto 0)
        );
    end component;

    component reg_buffer
        generic (N : integer := 8);
        Port (
            clk : in  STD_LOGIC;
            en  : in  STD_LOGIC;
            clr : in  STD_LOGIC;
            d   : in  STD_LOGIC_VECTOR(N-1 downto 0);
            q   : out STD_LOGIC_VECTOR(N-1 downto 0)
        );
    end component;

    component nbit_ALU
        generic (N : integer := 8);
        Port (
            A          : in  STD_LOGIC_VECTOR(N-1 downto 0);
            B          : in  STD_LOGIC_VECTOR(N-1 downto 0);
            op         : in  STD_LOGIC_VECTOR(3 downto 0);
            ALU_out    : out STD_LOGIC_VECTOR(N-1 downto 0);
            flag_zero  : out STD_LOGIC;
            flag_sign  : out STD_LOGIC;
            flag_carry : out STD_LOGIC;
            flag_ovf   : out STD_LOGIC
        );
    end component;

    -- Internal signals
    signal s_ram_addr  : STD_LOGIC_VECTOR(2 downto 0);
	 signal s_ram_mux_addr  : STD_LOGIC_VECTOR(2 downto 0);
    signal s_ram_dout  : STD_LOGIC_VECTOR(7 downto 0);
    signal s_reg_q     : STD_LOGIC_VECTOR(7 downto 0);
    signal s_alu_out   : STD_LOGIC_VECTOR(7 downto 0);
    signal s_mux_q_out : STD_LOGIC_VECTOR(7 downto 0);
    signal s_mux_p_out : STD_LOGIC_VECTOR(0 downto 0);
	 

begin

    -- Address multiplexer
    U_MUX : mux4to1_3bit
        port map (
            sel      => mux_sel,
            addr1    => Addr1,
            addr2    => Addr2,
            addr3    => Addr3,
            addr_out => s_ram_mux_addr
        );

    -- 3-bit address selection MUX
    U_MUX_2 : entity work.Mux2
        port map (
            X       => s_ram_mux_addr,
            Y       => ew_addr_out,
            mux_sel => ew_enbl(0),
            mux_out => s_ram_addr
        );

    -- 8-bit memory data selection MUX
    U_MUX_Q : entity work.Mux8
        port map (
            X       => s_alu_out,
            Y       => ew_data_out,
            mux_sel => ew_enbl(0),
            mux_out => s_mux_q_out
        );

    -- 1-bit write-enable selection MUX
    U_MUX_P : entity work.Mux1
        port map (
            X       => wea(0),
            Y       => wea_ew(0),
            mux_sel => ew_enbl(0),
            mux_out => s_mux_p_out(0)
        );

    -- Single-port Block RAM
    U_BRAM : mbram_model
        port map (
            clka  => clk,
            wea   => s_mux_p_out,
            addra => s_ram_addr,
            dina  => s_mux_q_out,
            douta => s_ram_dout
        );

    -- Operand A register
    U_REG_A : reg_buffer
        generic map (N => 8)
        port map (
            clk => clk,
            en  => Reg_enbl,
            clr => reg_clr,
            d   => s_ram_dout,
            q   => s_reg_q
        );

    -- 8-bit ALU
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

    Dout <= s_ram_dout;

end Structural;
