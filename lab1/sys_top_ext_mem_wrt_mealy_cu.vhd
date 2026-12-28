
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity sys_top_ext_mem_wrt_mealy_cu is
    port (
        clk       : in  STD_LOGIC;

        -- Main control unit inputs
        nrst      : in  STD_LOGIC;
        Enb       : in  STD_LOGIC;
        Opcode    : in  STD_LOGIC_VECTOR(3 downto 0);
        reg_clr   : in  STD_LOGIC;

        -- ALU operand and destination addresses
        Addr1     : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr2     : in  STD_LOGIC_VECTOR(2 downto 0);
        Addr3     : in  STD_LOGIC_VECTOR(2 downto 0);

        -- External memory write inputs
        w_rst     : in  STD_LOGIC;
        wrt_enb   : in  STD_LOGIC;
        data      : in  STD_LOGIC_VECTOR(7 downto 0);
        addr      : in  STD_LOGIC_VECTOR(2 downto 0);

        -- Datapath outputs
        Dout      : out STD_LOGIC_VECTOR(7 downto 0);
        flag_zero : out STD_LOGIC;
        flag_sign : out STD_LOGIC;
        flag_carry: out STD_LOGIC;
        flag_ovf  : out STD_LOGIC
    );
end entity sys_top_ext_mem_wrt_mealy_cu;


architecture Structural of sys_top_ext_mem_wrt_mealy_cu is

    --------------------------------------------------
    -- Enable switcher and reset OR gate signals
    --------------------------------------------------

    signal s_ew_active   : STD_LOGIC;
    signal s_cu_enb      : STD_LOGIC;
    signal s_cu_reset    : STD_LOGIC;
    signal s_cu_nrst     : STD_LOGIC;


    --------------------------------------------------
    -- Main control unit to datapath signals
    --------------------------------------------------

    signal s_reg_enbl    : STD_LOGIC;
    signal s_mux_sel     : STD_LOGIC_VECTOR(1 downto 0);
    signal s_wea         : STD_LOGIC_VECTOR(0 downto 0);
    signal s_op          : STD_LOGIC_VECTOR(3 downto 0);


    --------------------------------------------------
    -- External write unit to datapath signals
    --------------------------------------------------

    signal s_ew_data_out : STD_LOGIC_VECTOR(7 downto 0);
    signal s_ew_addr_out : STD_LOGIC_VECTOR(2 downto 0);
    signal s_wea_ew      : STD_LOGIC_VECTOR(0 downto 0);
    signal s_ew_enbl     : STD_LOGIC_VECTOR(0 downto 0);


begin

    --------------------------------------------------
    -- Enable Switcher
    -- Give external writes priority over the main CU.
    -- ew_enbl stays high in WRITE until w_rst = '0',
    -- so hold the interlock until RAM ownership is released.
    --------------------------------------------------

    s_ew_active <= wrt_enb or s_ew_enbl(0);
    s_cu_enb    <= Enb and not s_ew_active;

    --------------------------------------------------
    -- Reset OR gate (active-high reset requests)
    -- The CU's nrst port is active-low.
    --------------------------------------------------

    s_cu_reset <= (not nrst) or s_ew_active;
    s_cu_nrst  <= not s_cu_reset;

    --------------------------------------------------
    -- Main Mealy Control Unit
    --------------------------------------------------

    U_CU : entity work.mealy_control_unit

        port map (
            nrst     => s_cu_nrst,
            Opcode   => Opcode,
            Enb      => s_cu_enb,
            clk      => clk,

            Reg_enbl => s_reg_enbl,
            Mux_sel  => s_mux_sel,
            Wea      => s_wea(0),
            OP       => s_op
        );


    --------------------------------------------------
    -- External Write Mealy Control Unit
    --------------------------------------------------

    U_EW : entity work.External_Write

        port map (
            clk         => clk,
            w_rst       => w_rst,
            wrt_enb     => wrt_enb,

            data        => data,
            addr        => addr,

            ew_data_out => s_ew_data_out,
            wea_ew      => s_wea_ew(0),
            ew_addr_out => s_ew_addr_out,
            ew_enbl     => s_ew_enbl(0)
        );


    --------------------------------------------------
    -- Shared Datapath
    -- ALU, Register, Multiplexers and Block RAM
    --------------------------------------------------

    U_DP : entity work.datapath_mem_write_external

        port map (
            clk         => clk,

            -- Address inputs
            Addr1       => Addr1,
            Addr2       => Addr2,
            Addr3       => Addr3,

            -- Main control unit connections
            mux_sel     => s_mux_sel,
            Reg_enbl    => s_reg_enbl,
            reg_clr     => reg_clr,
            wea         => s_wea,
            opcode      => s_op,

            -- External write unit connections
            wea_ew      => s_wea_ew,
            ew_data_out => s_ew_data_out,
            ew_addr_out => s_ew_addr_out,
            ew_enbl     => s_ew_enbl,

            -- Datapath outputs
            Dout        => Dout,
            flag_zero   => flag_zero,
            flag_sign   => flag_sign,
            flag_carry  => flag_carry,
            flag_ovf    => flag_ovf
        );


end Structural;
