library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_moore_system_top_modle is
    generic (
        -- Set these to the BRAM initialization values (decimal, 0..255)
        -- to independently check the operand address selection.
        -- -1 disables the corresponding initial-value check.
        RAM_ADDR1_VALUE : integer range -1 to 255 := -1;
        RAM_ADDR2_VALUE : integer range -1 to 255 := -1
    );
end tb_moore_system_top_modle;

architecture Behavioral of tb_moore_system_top_modle is

    constant CLK_PERIOD : time := 10 ns;
    constant SETTLE     : time := 1 ns;

    signal clk       : std_logic := '0';
    signal nrst      : std_logic := '0';
    signal Enb       : std_logic := '0';
    signal opcode    : std_logic_vector(3 downto 0) := "0000";
    signal Addr1     : std_logic_vector(2 downto 0) := "001";
    signal Addr2     : std_logic_vector(2 downto 0) := "010";
    signal Addr3     : std_logic_vector(2 downto 0) := "011";
    signal Dout      : std_logic_vector(7 downto 0);
    signal flag_zero, flag_sign, flag_carry, flag_ovf : std_logic;
    signal finished  : boolean := false;

    -- Reference ALU: checks system integration, not the ALU algorithm.
    signal ref_a, ref_b, ref_result : std_logic_vector(7 downto 0);
    signal ref_op : std_logic_vector(3 downto 0);
    signal ref_zero, ref_sign, ref_carry, ref_ovf : std_logic;

begin

    DUT : entity work.moore_system_top_modle
        port map (
            clk        => clk,
            Addr1      => Addr1,
            Addr2      => Addr2,
            Addr3      => Addr3,
            nrst       => nrst,
            Enb        => Enb,
            opcode     => opcode,
            Dout       => Dout,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

    REF_ALU : entity work.nbit_ALU
        generic map (N => 8)
        port map (
            A          => ref_a,
            B          => ref_b,
            op         => ref_op,
            ALU_out    => ref_result,
            flag_zero  => ref_zero,
            flag_sign  => ref_sign,
            flag_carry => ref_carry,
            flag_ovf   => ref_ovf
        );

    -- 100 MHz clock; stops automatically after all tests.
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

        -- Sample after the rising edge and delta-cycle updates.
        procedure tick is
        begin
            wait until rising_edge(clk);
            wait for SETTLE;
        end procedure;

        procedure check_operand (
            constant value : in std_logic_vector(7 downto 0);
            constant addr  : in natural;
            constant tag   : in string
        ) is
            variable initial_value : integer := -1;
        begin
            assert not is_x(value)
                report tag & ": operand is uninitialized/unknown"
                severity failure;
            case addr is
                when 1 => initial_value := RAM_ADDR1_VALUE;
                when 2 => initial_value := RAM_ADDR2_VALUE;
                when others => null;
            end case;
            if initial_value >= 0 then
                assert value = std_logic_vector(to_unsigned(initial_value, 8))
                    report tag & ": operand address/data mismatch"
                    severity failure;
            end if;
        end procedure;

        procedure run_test (
            constant test_op : in std_logic_vector(3 downto 0);
            constant a_addr  : in natural;
            constant b_addr  : in natural;
            constant d_addr  : in natural
        ) is
            variable a_value, b_value, expected : std_logic_vector(7 downto 0);
            constant tag : string := "Opcode " &
                integer'image(to_integer(unsigned(test_op)));
        begin
            -- READ_STORED is a terminal state: reset before every test.
            wait until falling_edge(clk);
            nrst   <= '0';
            Enb    <= '0';
            opcode <= test_op;
            Addr1  <= std_logic_vector(to_unsigned(a_addr, 3));
            Addr2  <= std_logic_vector(to_unsigned(b_addr, 3));
            Addr3  <= std_logic_vector(to_unsigned(d_addr, 3));
            tick;
            tick;

            wait until falling_edge(clk);
            nrst <= '1';
            Enb  <= '1';

            tick; -- IDLE -> READ_A: request accepted
            Enb    <= '0';
            opcode <= "1111"; -- Verify the controller saved the original opcode.

            tick; -- READ_A -> LATCH_A: RAM output now contains operand A
            a_value := Dout;
            check_operand(a_value, a_addr, tag & " A");

            tick; -- LATCH_A -> DECODE: operand A is latched
            tick; -- DECODE -> READ_B or EXCT_N_STOR

            case test_op is
                when "0010" | "0011" | "1000" | "1001" | "1010" =>
                    -- A-type: RAM still holds operand A in EXCT_N_STOR.
                    b_value := a_value;
                    assert Dout = a_value
                        report tag & ": operand A changed before execution"
                        severity failure;
                when others =>
                    tick; -- READ_B -> EXCT_N_STOR: operand B is available
                    b_value := Dout;
                    check_operand(b_value, b_addr, tag & " B");
            end case;

            -- Compare while EXCT_N_STOR is active, BEFORE the write edge.
            ref_a  <= a_value;
            ref_b  <= b_value;
            ref_op <= test_op;
            wait for SETTLE;
            expected := ref_result;

            assert not is_x(expected)
                report tag & ": reference ALU result is unknown"
                severity failure;
            assert not is_x(std_logic_vector'(
                ref_zero & ref_sign & ref_carry & ref_ovf))
                report tag & ": reference ALU flags are unknown"
                severity failure;

            assert flag_zero = ref_zero
                report tag & ": ZERO flag mismatch" severity failure;
            assert flag_sign = ref_sign
                report tag & ": SIGN flag mismatch" severity failure;
            assert flag_carry = ref_carry
                report tag & ": CARRY flag mismatch" severity failure;
            assert flag_ovf = ref_ovf
                report tag & ": OVERFLOW flag mismatch" severity failure;

            tick; -- EXCT_N_STOR -> READ_STORED: RAM writes Addr3
            tick; -- READ_STORED: read back Addr3 (also works with NO_CHANGE)

            assert not is_x(Dout)
                report tag & ": stored result is unknown" severity failure;
            assert Dout = expected
                report tag & ": result mismatch; expected " &
                    integer'image(to_integer(unsigned(expected))) &
                    ", actual " & integer'image(to_integer(unsigned(Dout)))
                severity failure;

            tick; -- Confirm the stored result remains readable.
            assert Dout = expected
                report tag & ": stored result did not remain stable"
                severity failure;

            report tag & " PASS; result = " &
                integer'image(to_integer(unsigned(expected)))
                severity note;
        end procedure;

    begin
        -- Operands are read from the initialized BRAM. Addresses 1 and 2
        -- must contain known values; distinct nonzero values are preferable.
        for op_num in 0 to 10 loop
            run_test(std_logic_vector(to_unsigned(op_num, 4)),
                     1, 2, 3 + (op_num mod 5));
        end loop;

        -- Repeat with operands swapped and a different destination.
        for op_num in 0 to 10 loop
            run_test(std_logic_vector(to_unsigned(op_num, 4)),
                     2, 1, 3 + ((op_num + 1) mod 5));
        end loop;

        report "ALL 22 MOORE SYSTEM TESTS PASSED" severity note;
        finished <= true;
        wait;
    end process;

end Behavioral;
