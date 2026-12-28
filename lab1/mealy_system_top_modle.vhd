
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mealy_system_top_modle is
    port (
        clk        : in  STD_LOGIC;

        -- Address inputs
        Addr1      : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr2      : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr3      : in  STD_LOGIC_VECTOR(2 downto 0);

        -- Control inputs
        nrst       : in  STD_LOGIC;
        Enb        : in  STD_LOGIC;
        opcode     : in  STD_LOGIC_VECTOR(3 downto 0);

        -- Datapath output
        Dout       : out STD_LOGIC_VECTOR(7 downto 0);

        -- ALU status flags
        flag_zero  : out STD_LOGIC;
        flag_sign  : out STD_LOGIC;
        flag_carry : out STD_LOGIC;
        flag_ovf   : out STD_LOGIC
    );
end mealy_system_top_modle;

architecture Structural of mealy_system_top_modle is

    --------------------------------------------------
    -- Internal interconnection signals
    --------------------------------------------------

    signal s_reg_enbl : STD_LOGIC;
    signal s_mux_sel  : STD_LOGIC_VECTOR(1 downto 0);
    signal s_wea      : STD_LOGIC;
    signal s_wea_vec  : STD_LOGIC_VECTOR(0 downto 0);
    signal s_op       : STD_LOGIC_VECTOR(3 downto 0);

begin

    --------------------------------------------------
    -- Write enable type conversion
    --------------------------------------------------

    s_wea_vec(0) <= s_wea;

    --------------------------------------------------
    -- Mealy Control Unit
    --------------------------------------------------

    U_CONTROL : entity work.mealy_control_unit
        port map (
            nrst     => nrst,
            Opcode   => opcode,
            Enb      => Enb,
            clk      => clk,
            Reg_enbl => s_reg_enbl,
            Mux_sel  => s_mux_sel,
            Wea      => s_wea,
            OP       => s_op
        );

    --------------------------------------------------
    -- Datapath
    --------------------------------------------------

    U_DATAPATH : entity work.datapath_top
        port map (
            clk        => clk,
            Addr1      => Addr1,
            Addr2      => Addr2,
            Addr3      => Addr3,

            -- Control signal connections
            mux_sel    => s_mux_sel,
            Reg_enbl   => s_reg_enbl,
            reg_clr    => nrst,
            wea        => s_wea_vec,
            opcode     => s_op,

            -- Datapath output
            Dout       => Dout,

            -- ALU status flags
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

end Structural;
