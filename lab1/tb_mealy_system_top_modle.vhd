library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mealy_system_top_modle is
    generic (
        -- Enable only after setting expected results from the actual
        -- BRAM initialization and ALU opcode definitions.
        CHECK_GOLDEN : boolean := false;
        EXPECT_A     : std_logic_vector(7 downto 0) := x"00";
        EXPECT_B     : std_logic_vector(7 downto 0) := x"00"
    );
end entity;

architecture Behavioral of tb_mealy_system_top_modle is
    constant CLK_PERIOD : time := 10 ns;
    signal clk, nrst, Enb : std_logic := '0';
    signal finished : boolean := false;
    signal Addr1 : std_logic_vector(2 downto 0) := "001";
    signal Addr2 : std_logic_vector(2 downto 0) := "010";
    signal Addr3 : std_logic_vector(2 downto 0) := "011";
    signal opcode : std_logic_vector(3 downto 0) := "0000";
    signal Dout, ref_Dout : std_logic_vector(7 downto 0);
    signal flag_zero, flag_sign, flag_carry, flag_ovf : std_logic;
    signal ref_zero, ref_sign, ref_carry, ref_ovf : std_logic;

    -- Independently generated expected Mealy control signals.
    signal ref_mux : std_logic_vector(1 downto 0) := "00";
    signal ref_reg : std_logic := '0';
    signal ref_wea : std_logic_vector(0 downto 0) := "0";
    signal ref_op  : std_logic_vector(3 downto 0) := "0000";

    function is_binary(v : std_logic_vector) return boolean is
    begin
        for i in v'range loop
            if v(i) /= '0' and v(i) /= '1' then
                return false;
            end if;
        end loop;
        return true;
    end function;
begin
    -- Complete system under test.
    DUT : entity work.mealy_system_top_modle
        port map (
            clk => clk, Addr1 => Addr1, Addr2 => Addr2, Addr3 => Addr3,
            nrst => nrst, Enb => Enb, opcode => opcode,
            Dout => Dout, flag_zero => flag_zero, flag_sign => flag_sign,
            flag_carry => flag_carry, flag_ovf => flag_ovf
        );

    -- Reference datapath: separate BRAM instance, same initial contents.
    -- No control unit is used here; the stimulus sets expected controls.
    REF_DP : entity work.datapath_top
        port map (
            clk => clk, Addr1 => Addr1, Addr2 => Addr2, Addr3 => Addr3,
            mux_sel => ref_mux, Reg_enbl => ref_reg, reg_clr => nrst,
            wea => ref_wea, opcode => ref_op, Dout => ref_Dout,
            flag_zero => ref_zero, flag_sign => ref_sign,
            flag_carry => ref_carry, flag_ovf => ref_ovf
        );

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

    stimulus : process
        variable unknown_results : natural := 0;

        procedure compare_outputs(label_text : string) is
        begin
            assert Dout = ref_Dout
                report "FAIL: Dout - " & label_text severity failure;
            assert flag_zero = ref_zero
                report "FAIL: flag_zero - " & label_text severity failure;
            assert flag_sign = ref_sign
                report "FAIL: flag_sign - " & label_text severity failure;
            assert flag_carry = ref_carry
                report "FAIL: flag_carry - " & label_text severity failure;
            assert flag_ovf = ref_ovf
                report "FAIL: flag_ovf - " & label_text severity failure;
        end procedure;

        procedure drive_expected(
            r : std_logic; m : std_logic_vector(1 downto 0);
            w : std_logic; o : std_logic_vector(3 downto 0);
            label_text : string
        ) is
        begin
            ref_reg <= r;
            ref_mux <= m;
            ref_wea(0) <= w;
            ref_op <= o;
            wait for 1 ns; -- settle behavioral combinational logic
            compare_outputs(label_text);
        end procedure;

        -- Apply expected controls for the current state, then clock it.
        procedure step(
            r : std_logic; m : std_logic_vector(1 downto 0);
            w : std_logic; o : std_logic_vector(3 downto 0);
            label_text : string
        ) is
        begin
            drive_expected(r, m, w, o, label_text);
            wait until rising_edge(clk);
            wait for 1 ns;
        end procedure;

        procedure reset_dut is
        begin
            nrst <= '0';
            Enb <= '0';
            step('0', "00", '0', "0000", "Reset");
            nrst <= '1';
            step('0', "00", '0', "0000", "Disabled IDLE");
        end procedure;

        procedure test_valid(
            code : std_logic_vector(3 downto 0);
            decode_mux : std_logic_vector(1 downto 0);
            destination : std_logic_vector(2 downto 0);
            check_result : boolean := false;
            expected : std_logic_vector(7 downto 0) := x"00"
        ) is
        begin
            reset_dut;
            Addr3 <= destination;
            opcode <= code;
            Enb <= '1';

            step('0', "01", '0', "0000", "Enabled IDLE");
            step('1', "01", '0', "0000", "READ / latch A");
            step('0', decode_mux, '0', code, "DECODE");
            step('0', "11", '1', code, "EXECUTE / RAM write");

            -- STORE holds the destination address; allow readback time.
            step('0', "11", '0', "0000", "STORE 1");
            step('0', "11", '0', "0000", "STORE 2");
            step('0', "11", '0', "0000", "STORE 3");
            compare_outputs("Final RAM readback");

            if not is_binary(Dout) then
                unknown_results := unknown_results + 1;
                report "UNKNOWN RAM result: check BRAM initialization and reset"
                    severity warning;
            end if;

            if check_result then
                assert Dout = expected
                    report "FAIL: Independent expected RAM result"
                    severity failure;
            end if;

            -- STORE must hold even with enable low and an invalid opcode.
            Enb <= '0';
            opcode <= "1111";
            step('0', "11", '0', "0000", "STORE hold");
            step('0', "11", '0', "0000", "STORE hold again");
            compare_outputs("STORE hold readback");
        end procedure;

        procedure test_invalid(code : std_logic_vector(3 downto 0)) is
        begin
            reset_dut;
            opcode <= code;
            Enb <= '1';
            step('0', "00", '0', "0000", "Invalid opcode IDLE");
            step('0', "00", '0', "0000", "Invalid opcode hold");
        end procedure;

    begin
        -- Disabled controller with valid opcode.
        reset_dut;
        opcode <= "0010";
        step('0', "00", '0', "0000", "Disabled with valid opcode");
        step('0', "00", '0', "0000", "Disabled hold");

        -- First two instructions can also check independent golden results.
        -- Sources: RAM addresses 1 and 2; destinations: 3 and 4.
        test_valid("0010", "01", "011", CHECK_GOLDEN, EXPECT_A);
        test_valid("0100", "10", "100", CHECK_GOLDEN, EXPECT_B);

        -- Remaining opcode A instructions.
        test_valid("0011", "01", "011");
        test_valid("1000", "01", "100");
        test_valid("1001", "01", "011");
        test_valid("1010", "01", "100");

        -- Remaining opcode B instructions.
        test_valid("0000", "10", "011");
        test_valid("0001", "10", "100");
        test_valid("0101", "10", "011");
        test_valid("0110", "10", "100");
        test_valid("0111", "10", "011");

        -- All five unsupported opcodes.
        test_invalid("1011");
        test_invalid("1100");
        test_invalid("1101");
        test_invalid("1110");
        test_invalid("1111");

        -- Invalid opcode introduced during DECODE: return to IDLE.
        reset_dut;
        opcode <= "0010";
        Enb <= '1';
        step('0', "01", '0', "0000", "Decode abort start");
        step('1', "01", '0', "0000", "Decode abort READ");
        opcode <= "1111";
        step('0', "00", '0', "0000", "Invalid during DECODE");
        step('0', "00", '0', "0000", "Returned to IDLE");

        -- Asynchronous reset during EXECUTE, before the write edge.
        reset_dut;
        opcode <= "0010";
        Enb <= '1';
        step('0', "01", '0', "0000", "Reset test IDLE");
        step('1', "01", '0', "0000", "Reset test READ");
        step('0', "01", '0', "0010", "Reset test DECODE");
        drive_expected('0', "11", '1', "0010", "Before reset");
        nrst <= '0';
        Enb <= '0';
        step('0', "00", '0', "0000", "Async reset before write");
        nrst <= '1';
        step('0', "00", '0', "0000", "After reset");
        compare_outputs("End of tests");

        finished <= true;
        assert unknown_results = 0
            report "FAIL: At least one stored result contains unknown bits"
            severity failure;
        if CHECK_GOLDEN then
            report "PASS: Integration comparisons and two golden checks passed"
                severity note;
        else
            report "PASS: Integration comparisons passed; golden checks disabled"
                severity note;
        end if;
        wait;
    end process;
end architecture Behavioral;
