library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_datapath is
end tb_datapath;

architecture Behavioral of tb_datapath is

    component datapath_top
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

    -- Clock period
    constant CLK_PERIOD : time := 10 ns;

    -- Stimulus signals
    signal clk        : STD_LOGIC := '0';
    signal Addr1      : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal Addr2      : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal Addr3      : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal mux_sel    : STD_LOGIC_VECTOR (1 downto 0) := "00";
    signal reg_en     : STD_LOGIC := '0';
    signal reg_clr    : STD_LOGIC := '0';
    signal wea        : STD_LOGIC_VECTOR (0 downto 0) := "0";
    signal opcode     : STD_LOGIC_VECTOR (3 downto 0) := "0000";

    -- Observed outputs
    signal Dout       : STD_LOGIC_VECTOR (7 downto 0);
    signal flag_zero  : STD_LOGIC;
    signal flag_sign  : STD_LOGIC;
    signal flag_carry : STD_LOGIC;
    signal flag_ovf   : STD_LOGIC;

begin

    -- Instantiate Unit Under Test (UUT)
    UUT : datapath_top
        port map (
            clk        => clk,
            Addr1      => Addr1,
            Addr2      => Addr2,
            Addr3      => Addr3,
            mux_sel    => mux_sel,
            reg_en     => reg_en,
            reg_clr    => reg_clr,
            wea        => wea,
            opcode     => opcode,
            Dout       => Dout,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

    -- Clock generation
    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Self-testing stimulus process
    stim_proc : process
        variable err_cnt : integer := 0;

        -- Procedure for 2-operand ALU instructions: Mem[a3] <= Mem[a1] op Mem[a2]
        procedure exec_two_op (
            constant a1       : in std_logic_vector(2 downto 0);
            constant a2       : in std_logic_vector(2 downto 0);
            constant a3       : in std_logic_vector(2 downto 0);
            constant op       : in std_logic_vector(3 downto 0);
            constant expected : in std_logic_vector(7 downto 0);
            constant test_msg : in string
        ) is
        begin
            Addr1  <= a1;
            Addr2  <= a2;
            Addr3  <= a3;
            opcode <= op;

            -- Cycle 1: Present Addr1 to BRAM
            mux_sel <= "01";
            wea     <= "0";
            reg_en  <= '0';
            wait until rising_edge(clk);

            -- Cycle 2: Latch Mem[Addr1] into Reg A, present Addr2 to BRAM
            mux_sel <= "10";
            reg_en  <= '1';
            wait until rising_edge(clk);

            -- Cycle 3: Write ALU_out into Mem[Addr3]
            mux_sel <= "11";
            reg_en  <= '0';
            wea     <= "1";
            wait until rising_edge(clk);

            -- Cycle 4: Read back Mem[Addr3] to verify
            wea     <= "0";
            wait until rising_edge(clk);
            wait for 1 ns; -- Allow BRAM output propagation

            if Dout /= expected then
                report "FAIL [" & test_msg & "]: Expected " &
                       integer'image(to_integer(unsigned(expected))) &
                       ", Got " & integer'image(to_integer(unsigned(Dout)))
                    severity error;
                err_cnt := err_cnt + 1;
            else
                report "PASS [" & test_msg & "]: Result = " &
                       integer'image(to_integer(unsigned(Dout)))
                    severity note;
            end if;
        end procedure;

        -- Procedure for 1-operand ALU instructions: Mem[a3] <= op(Mem[a1])
        -- Skips reading Addr2 as required by specification
        procedure exec_one_op (
            constant a1       : in std_logic_vector(2 downto 0);
            constant a3       : in std_logic_vector(2 downto 0);
            constant op       : in std_logic_vector(3 downto 0);
            constant expected : in std_logic_vector(7 downto 0);
            constant test_msg : in string
        ) is
        begin
            Addr1  <= a1;
            Addr3  <= a3;
            opcode <= op;

            -- Cycle 1: Present Addr1 to BRAM
            mux_sel <= "01";
            wea     <= "0";
            reg_en  <= '0';
            wait until rising_edge(clk);

            -- Cycle 2: Latch Mem[Addr1] into Reg A (skip Addr2 read)
            mux_sel <= "11";
            reg_en  <= '1';
            wait until rising_edge(clk);

            -- Cycle 3: Write ALU_out into Mem[Addr3]
            reg_en  <= '0';
            wea     <= "1";
            wait until rising_edge(clk);

            -- Cycle 4: Read back Mem[Addr3] to verify
            wea     <= "0";
            wait until rising_edge(clk);
            wait for 1 ns;

            if Dout /= expected then
                report "FAIL [" & test_msg & "]: Expected " &
                       integer'image(to_integer(unsigned(expected))) &
                       ", Got " & integer'image(to_integer(unsigned(Dout)))
                    severity error;
                err_cnt := err_cnt + 1;
            else
                report "PASS [" & test_msg & "]: Result = " &
                       integer'image(to_integer(unsigned(Dout)))
                    severity note;
            end if;
        end procedure;

    begin
        -- Step 0: Clear Register A to 0x00
        reg_clr <= '1';
        wait for CLK_PERIOD * 2;
        reg_clr <= '0';
        wait until rising_edge(clk);

        -- Step 1: Bootstrap initial test values into BRAM via ALU
        -- With Reg A = 0x00 and opcode = "1001" (INC), ALU_out = 0x01. Write 1 to Addr "000".
        Addr3   <= "000";
        opcode  <= "1001"; -- INC: 0 + 1 = 1
        mux_sel <= "11";
        wea     <= "1";
        wait until rising_edge(clk);
        wea     <= "0";
        wait until rising_edge(clk);

        -- Generate 2 in Addr "001" (1 << 1)
        exec_one_op("000", "001", "0010", x"02", "Bootstrap Mem[1] = 2");
        -- Generate 3 in Addr "010" (1 + 2)
        exec_two_op("000", "001", "010", "0000", x"03", "Bootstrap Mem[2] = 3");
        -- Generate 5 in Addr "011" (2 + 3)
        exec_two_op("001", "010", "011", "0000", x"05", "Bootstrap Mem[3] = 5");

        -- Step 2: Verify Two-Operand Instructions (Mem[3]=5, Mem[2]=3)
        exec_two_op("011", "010", "100", "0000", x"08", "ADD: 5 + 3 = 8");
        exec_two_op("011", "010", "100", "0001", x"02", "SUB: 5 - 3 = 2");
        exec_two_op("011", "010", "100", "0100", x"01", "GT:  5 > 3 = 1");
        exec_two_op("010", "011", "100", "0100", x"00", "GT:  3 > 5 = 0");
        exec_two_op("011", "011", "100", "0101", x"01", "EQ:  5 = 5 = 1");
        exec_two_op("011", "010", "100", "0110", x"01", "AND: 5 and 3 = 1");
        exec_two_op("011", "010", "100", "0111", x"07", "OR:  5 or 3 = 7");

        -- Step 3: Verify Single-Operand Instructions (Mem[3]=5)
        exec_one_op("011", "101", "0010", x"0A", "SHL: 5 << 1 = 10");
        exec_one_op("101", "101", "0011", x"05", "SHR: 10 >> 1 = 5");
        exec_one_op("011", "101", "1000", x"FA", "NOT: not(5) = 250 (0xFA)");
        exec_one_op("011", "101", "1001", x"06", "INC: 5 + 1 = 6");
        exec_one_op("101", "101", "1010", x"05", "DEC: 6 - 1 = 5");

        -- Step 4: Verify Zero Flag on 5 - 5 = 0
        exec_two_op("011", "011", "110", "0001", x"00", "SUB Zero Flag Test: 5 - 5 = 0");
        assert flag_zero = '1'
            report "FAIL: flag_zero was not asserted when ALU_out = 0"
            severity error;

        -- Final Summary
        if err_cnt = 0 then
            report "=== ALL DATAPATH TESTS PASSED SUCCESSFULLY ===" severity note;
        else
            report "=== DATAPATH TEST FAILED WITH " & integer'image(err_cnt) & " ERRORS ==="
                severity failure;
        end if;

        wait;
    end process;

end Behavioral;