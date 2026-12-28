library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_nbit_ALU is
end tb_nbit_ALU;

architecture sim of tb_nbit_ALU is
    constant N : integer := 8;

    -- Unit Under Test (UUT) signals
    signal A          : std_logic_vector(N-1 downto 0) := (others => '0');
    signal B          : std_logic_vector(N-1 downto 0) := (others => '0');
    signal op         : std_logic_vector(3 downto 0)   := (others => '0');
    signal ALU_out    : std_logic_vector(N-1 downto 0);
    signal flag_zero  : std_logic;
    signal flag_sign  : std_logic;
    signal flag_carry : std_logic;
    signal flag_ovf   : std_logic;

    -- Helper function to print std_logic_vector values in VHDL-93 & VHDL-2008
    function to_bstring(slv : std_logic_vector) return string is
        variable res : string(1 to slv'length);
        variable idx : integer := 1;
    begin
        for i in slv'range loop
            res(idx) := std_logic'image(slv(i))(2);
            idx := idx + 1;
        end loop;
        return res;
    end function;

begin

    -- Instantiate the 8-bit ALU
    uut: entity work.nbit_ALU
        generic map (
            N => N
        )
        port map (
            A          => A,
            B          => B,
            op         => op,
            ALU_out    => ALU_out,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

    -- Stimulus and self-checking process
    stim_proc: process
        variable total_tests : integer := 0;
        variable error_count : integer := 0;

        procedure check_alu (
            constant test_name : in string;
            constant in_A      : in std_logic_vector(N-1 downto 0);
            constant in_B      : in std_logic_vector(N-1 downto 0);
            constant in_op     : in std_logic_vector(3 downto 0);
            constant exp_out   : in std_logic_vector(N-1 downto 0);
            constant exp_Z     : in std_logic;
            constant exp_S     : in std_logic;
            constant exp_C     : in std_logic;
            constant exp_V     : in std_logic
        ) is
        begin
            A  <= in_A;
            B  <= in_B;
            op <= in_op;
            wait for 10 ns;

            total_tests := total_tests + 1;

            if (ALU_out /= exp_out) or (flag_zero /= exp_Z) or (flag_sign /= exp_S) or
               (flag_carry /= exp_C) or (flag_ovf /= exp_V) then
                error_count := error_count + 1;
                report "FAIL [" & test_name & "] | " &
                       "Expected out=" & to_bstring(exp_out) &
                       " Z=" & std_logic'image(exp_Z) &
                       " S=" & std_logic'image(exp_S) &
                       " C=" & std_logic'image(exp_C) &
                       " V=" & std_logic'image(exp_V) &
                       " | Got out=" & to_bstring(ALU_out) &
                       " Z=" & std_logic'image(flag_zero) &
                       " S=" & std_logic'image(flag_sign) &
                       " C=" & std_logic'image(flag_carry) &
                       " V=" & std_logic'image(flag_ovf)
                severity error;
            end if;
        end procedure;

    begin
        -- =====================================================================
        -- 1. Addition ("0000")
        -- =====================================================================
        check_alu("ADD normal (10 + 20)",
                  "00001010", "00010100", "0000", "00011110", '0', '0', '0', '0');

        check_alu("ADD zero wrap (255 + 1)",
                  "11111111", "00000001", "0000", "00000000", '1', '0', '1', '0');

        check_alu("ADD positive overflow (+100 + +50)",
                  "01100100", "00110010", "0000", "10010110", '0', '1', '0', '1');

        check_alu("ADD negative overflow (-100 + -80)",
                  "10011100", "10110000", "0000", "01001100", '0', '0', '1', '1');

        -- =====================================================================
        -- 2. Subtraction ("0001")
        -- =====================================================================
        check_alu("SUB normal (25 - 10)",
                  "00011001", "00001010", "0001", "00001111", '0', '0', '0', '0');

        check_alu("SUB equal (42 - 42)",
                  "00101010", "00101010", "0001", "00000000", '1', '0', '0', '0');

        check_alu("SUB borrow (3 - 5)",
                  "00000011", "00000101", "0001", "11111110", '0', '1', '1', '0');

        check_alu("SUB signed overflow (+127 - -1)",
                  "01111111", "11111111", "0001", "10000000", '0', '1', '1', '1');

        -- =====================================================================
        -- 3. Logical Shifts ("0010", "0011")
        -- =====================================================================
        check_alu("SLL carry out 1",
                  "10110001", "00000000", "0010", "01100010", '0', '0', '1', '0');

        check_alu("SLL sets sign bit",
                  "01000000", "00000000", "0010", "10000000", '0', '1', '0', '0');

        check_alu("SRL to zero with carry",
                  "00000001", "00000000", "0011", "00000000", '1', '0', '1', '0');

        check_alu("SRL normal",
                  "10000010", "00000000", "0011", "01000001", '0', '0', '0', '0');

        -- =====================================================================
        -- 4. Comparisons ("0100", "0101")
        -- =====================================================================
        check_alu("GT signed (+5 > -1)",
                  "00000101", "11111111", "0100", "00000001", '0', '0', '0', '0');

        check_alu("GT signed (-5 > +2 is false)",
                  "11111011", "00000010", "0100", "00000000", '1', '0', '0', '0');

        check_alu("EQ true",
                  "10101010", "10101010", "0101", "00000001", '0', '0', '0', '0');

        check_alu("EQ false",
                  "10101010", "01010101", "0101", "00000000", '1', '0', '0', '0');

        -- =====================================================================
        -- 5. Bitwise Logic ("0110", "0111", "1000")
        -- =====================================================================
        check_alu("AND non-zero",
                  "11110000", "10101010", "0110", "10100000", '0', '1', '0', '0');

        check_alu("AND zero mask",
                  "10101010", "01010101", "0110", "00000000", '1', '0', '0', '0');

        check_alu("OR",
                  "10100000", "00000101", "0111", "10100101", '0', '1', '0', '0');

        check_alu("NOT all ones -> zero",
                  "11111111", "00000000", "1000", "00000000", '1', '0', '0', '0');

        check_alu("NOT alternating",
                  "01010101", "00000000", "1000", "10101010", '0', '1', '0', '0');

        -- =====================================================================
        -- 6. Increment, Decrement & Unused Opcode ("1001", "1010", "1111")
        -- =====================================================================
        check_alu("INC normal",
                  "00001111", "00000000", "1001", "00010000", '0', '0', '0', '0');

        check_alu("INC wrap-around",
                  "11111111", "00000000", "1001", "00000000", '1', '0', '1', '0');

        check_alu("DEC to zero",
                  "00000001", "00000000", "1010", "00000000", '1', '0', '0', '0');

        check_alu("DEC borrow underflow",
                  "00000000", "00000000", "1010", "11111111", '0', '1', '1', '0');

        check_alu("OTHERS unused opcode (1111)",
                  "11111111", "11111111", "1111", "00000000", '1', '0', '0', '0');

        -- =====================================================================
        -- Final Summary Report
        -- =====================================================================
        if error_count = 0 then
            report "SIMULATION PASSED: All " & integer'image(total_tests) &
                   " ALU test cases succeeded with 0 errors."
            severity note;
        else
            report "SIMULATION FAILED: " & integer'image(error_count) &
                   " out of " & integer'image(total_tests) & " test cases failed."
            severity failure;
        end if;

        wait;
    end process;

end sim;