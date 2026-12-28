
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mealy_control_unit is
end entity tb_mealy_control_unit;

architecture Behavioral of tb_mealy_control_unit is

    -- Input signals
    signal nrst   : std_logic := '0';
    signal Opcode : std_logic_vector(3 downto 0) := "0000";
    signal Enb    : std_logic := '0';
    signal clk    : std_logic := '0';

    -- Output signals
    signal Reg_enbl : std_logic;
    signal Mux_sel  : std_logic_vector(1 downto 0);
    signal Wea      : std_logic;
    signal OP       : std_logic_vector(3 downto 0);

    -- Clock configuration
    constant CLK_PERIOD : time := 10 ns;
    signal finished : boolean := false;

begin

    -- Device Under Test (DUT)
    DUT : entity work.mealy_control_unit
        port map (
            nrst     => nrst,
            Opcode   => Opcode,
            Enb      => Enb,
            clk      => clk,
            Reg_enbl => Reg_enbl,
            Mux_sel  => Mux_sel,
            Wea      => Wea,
            OP       => OP
        );

    --------------------------------------------------
    -- Clock generation: 100 MHz
    --------------------------------------------------

    clock_process : process
    begin
        while not finished loop
            clk <= '0';
            wait for CLK_PERIOD / 2;

            clk <= '1';
            wait for CLK_PERIOD / 2;
        end loop;

        clk <= '0';
        wait;
    end process;

    --------------------------------------------------
    -- Stimulus process
    --------------------------------------------------

    stimulus : process

        -- Wait for the next rising clock edge
        procedure tick is
        begin
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;

        -- Check the expected outputs
        procedure check_outputs (
            r : std_logic;
            m : std_logic_vector(1 downto 0);
            w : std_logic;
            o : std_logic_vector(3 downto 0);
            label_text : string
        ) is
        begin
            assert Reg_enbl = r and
                   Mux_sel = m and
                   Wea = w and
                   OP = o

                report "FAIL: " & label_text
                severity error;
        end procedure;

        -- Reset the control unit
        procedure reset_dut is
        begin
            nrst <= '0';
            Enb  <= '0';

            wait for 1 ns;

            check_outputs(
                '0', "00", '0', "0000", "Reset"
            );

            tick;

            nrst <= '1';
            wait for 1 ns;
        end procedure;

        -- Test a valid opcode
        procedure test_valid (
            code : std_logic_vector(3 downto 0);
            decode_mux : std_logic_vector(1 downto 0)
        ) is
        begin
            reset_dut;

            Opcode <= code;
            Enb    <= '1';

            wait for 1 ns;

            -- IDLE: Enabled with a valid opcode
            check_outputs(
                '0', "01", '0', "0000", "IDLE enabled"
            );

            -- READ state
            tick;
            check_outputs(
                '1', "01", '0', "0000", "READ"
            );

            -- DECODE state
            tick;
            check_outputs(
                '0', decode_mux, '0', code, "DECODE"
            );

            -- EXECUTE state
            tick;
            check_outputs(
                '0', "11", '1', code, "EXECUTE"
            );

            -- STORE state
            tick;
            check_outputs(
                '0', "11", '0', "0000", "STORE"
            );

            -- Verify STORE self-loop
            tick;
            check_outputs(
                '0', "11", '0', "0000", "STORE hold"
            );

        end procedure;

        -- Test an invalid opcode
        procedure test_invalid (
            code : std_logic_vector(3 downto 0)
        ) is
        begin
            reset_dut;

            Opcode <= code;
            Enb    <= '1';

            wait for 1 ns;

            check_outputs(
                '0', "00", '0', "0000", "Invalid opcode"
            );

            tick;

            check_outputs(
                '0', "00", '0', "0000", "Invalid hold"
            );

        end procedure;

    begin

        ------------------------------------------------
        -- TEST 1: Disabled control unit
        ------------------------------------------------

        reset_dut;

        Opcode <= "0010";
        Enb    <= '0';

        wait for 1 ns;
        tick;

        check_outputs(
            '0', "00", '0', "0000", "Disabled IDLE"
        );

        ------------------------------------------------
        -- TEST 2: Opcode A instructions
        ------------------------------------------------

        test_valid("0010", "01");
        test_valid("0011", "01");
        test_valid("1000", "01");
        test_valid("1001", "01");
        test_valid("1010", "01");

        ------------------------------------------------
        -- TEST 3: Opcode B instructions
        ------------------------------------------------

        test_valid("0000", "10");
        test_valid("0001", "10");
        test_valid("0100", "10");
        test_valid("0101", "10");
        test_valid("0110", "10");
        test_valid("0111", "10");

        ------------------------------------------------
        -- TEST 4: Invalid opcodes
        ------------------------------------------------

        test_invalid("1011");
        test_invalid("1100");
        test_invalid("1101");
        test_invalid("1110");
        test_invalid("1111");

        ------------------------------------------------
        -- TEST 5: Reset during EXECUTE
        ------------------------------------------------

        reset_dut;

        Opcode <= "0010";
        Enb    <= '1';

        tick;  -- READ
        tick;  -- DECODE
        tick;  -- EXECUTE

        check_outputs(
            '0', "11", '1', "0010", "Before reset"
        );

        nrst <= '0';
        wait for 1 ns;

        check_outputs(
            '0', "00", '0', "0000", "Reset in EXECUTE"
        );

        ------------------------------------------------
        -- End simulation
        ------------------------------------------------

        report "Testbench completed. Check for assertion errors."
            severity note;

        finished <= true;

        wait;

    end process;

end architecture Behavioral;
