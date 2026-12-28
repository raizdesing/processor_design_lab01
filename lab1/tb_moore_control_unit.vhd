
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_moore_control_unit is
end entity tb_moore_control_unit;

architecture Behavioral of tb_moore_control_unit is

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

    --------------------------------------------------
    -- Device Under Test (DUT)
    --------------------------------------------------

    DUT : entity work.moore_control_unit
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

        -- Check expected output values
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
                severity failure;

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

        ------------------------------------------------
        -- Test a valid opcode
        ------------------------------------------------

        procedure test_valid (
            code : std_logic_vector(3 downto 0);
            group_b : boolean;
            change_opcode : boolean := false;
            reset_during_write : boolean := false
        ) is
        begin

            reset_dut;

            Opcode <= code;
            Enb    <= '1';

            wait for 1 ns;

            -- IDLE: Outputs remain unchanged
            -- until the next rising clock edge

            check_outputs(
                '0', "00", '0', "0000", "Enabled IDLE"
            );

            -- READ_A state

            tick;

            check_outputs(
                '0', "01", '0', "0000", "READ_A"
            );

            -- Optional saved opcode test

            if change_opcode then

                Opcode <= "1111";
                wait for 1 ns;

                check_outputs(
                    '0', "01", '0', "0000",
                    "READ_A input change"
                );

            end if;

            -- LATCH_A state

            tick;

            check_outputs(
                '1', "01", '0', "0000", "LATCH_A"
            );

            -- DECODE state

            tick;

            check_outputs(
                '0', "01", '0', "0000", "DECODE"
            );

            -- READ_B state: Opcode B only

            if group_b then

                tick;

                check_outputs(
                    '0', "10", '0', "0000", "READ_B"
                );

            end if;

            -- EXCT_N_STOR state

            tick;

            check_outputs(
                '0', "11", '1', code, "EXCT_N_STOR"
            );

            -- Verify that OP uses the saved opcode

            if change_opcode then

                Opcode <= "0101";
                wait for 1 ns;

                check_outputs(
                    '0', "11", '1', code,
                    "Saved opcode during write"
                );

            end if;

            if reset_during_write then

                -- Asynchronous reset during execution

                nrst <= '0';
                Enb  <= '0';

                wait for 1 ns;

                check_outputs(
                    '0', "00", '0', "0000",
                    "Reset during write"
                );

            else

                -- READ_STORED state

                tick;

                check_outputs(
                    '0', "11", '0', "0000",
                    "READ_STORED"
                );

                -- Verify READ_STORED self-loop

                tick;

                check_outputs(
                    '0', "11", '0', "0000",
                    "READ_STORED hold"
                );

            end if;

        end procedure;

        ------------------------------------------------
        -- Test an invalid opcode
        ------------------------------------------------

        procedure test_invalid (
            code : std_logic_vector(3 downto 0)
        ) is
        begin

            reset_dut;

            Opcode <= code;
            Enb    <= '1';

            wait for 1 ns;

            check_outputs(
                '0', "00", '0', "0000",
                "Invalid opcode"
            );

            tick;

            check_outputs(
                '0', "00", '0', "0000",
                "Invalid hold"
            );

        end procedure;

    begin

        ------------------------------------------------
        -- TEST 1: Disabled control unit
        ------------------------------------------------

        reset_dut;

        Opcode <= "0010";
        Enb    <= '0';

        tick;

        check_outputs(
            '0', "00", '0', "0000", "Disabled IDLE"
        );

        ------------------------------------------------
        -- TEST 2: Opcode A instructions
        ------------------------------------------------

        test_valid("0010", false);
        test_valid("0011", false);
        test_valid("1000", false);
        test_valid("1001", false);
        test_valid("1010", false);

        ------------------------------------------------
        -- TEST 3: Opcode B instructions
        ------------------------------------------------

        test_valid("0000", true);
        test_valid("0001", true);
        test_valid("0100", true);
        test_valid("0101", true);
        test_valid("0110", true);
        test_valid("0111", true);

        ------------------------------------------------
        -- TEST 4: Invalid opcodes
        ------------------------------------------------

        test_invalid("1011");
        test_invalid("1100");
        test_invalid("1101");
        test_invalid("1110");
        test_invalid("1111");

        ------------------------------------------------
        -- TEST 5: Saved opcode register
        ------------------------------------------------

        test_valid(
            "0010", false, change_opcode => true
        );

        test_valid(
            "0100", true, change_opcode => true
        );

        ------------------------------------------------
        -- TEST 6: Reset during execution
        ------------------------------------------------

        test_valid(
            "0010", false, reset_during_write => true
        );

        ------------------------------------------------
        -- End simulation
        ------------------------------------------------

        report "PASS: All Moore control unit tests passed."
            severity note;

        finished <= true;

        wait;

    end process;

end architecture Behavioral;
