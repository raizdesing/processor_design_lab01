library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_system_top is
end tb_system_top;

architecture Behavioral of tb_system_top is

    -- Component Declaration for the Unit Under Test (UUT)
    component system_top is
        Port (
            clk        : in  STD_LOGIC;
            nrst        : in  STD_LOGIC;
            Enb        : in  STD_LOGIC;
            opcode     : in  STD_LOGIC_VECTOR (3 downto 0);
            Addr1      : in  STD_LOGIC_VECTOR (2 downto 0);
            Addr2      : in  STD_LOGIC_VECTOR (2 downto 0);
            Addr3      : in  STD_LOGIC_VECTOR (2 downto 0);
            Dout       : out STD_LOGIC_VECTOR (7 downto 0);
            flag_zero  : out STD_LOGIC;
            flag_sign  : out STD_LOGIC;
            flag_carry : out STD_LOGIC;
            flag_ovf   : out STD_LOGIC
        );
    end component;

    -- Clock & Configuration Constants
    constant CLK_PERIOD      : time    := 10 ns;
    -- Set to TRUE if your Block RAM (.coe) already preloads RAM[1]=0x06 and RAM[2]=0x03.
    -- Keep FALSE if Block RAM initializes to 0x00 on startup (auto-seeds operands finrst).
    constant C_RAM_PRELOADED : boolean := false;

    -- Fixed MUX Address Mapping:
    -- mux_sel = "01" -> Addr1 ("001")
    -- mux_sel = "10" -> Addr2 ("010")
    -- mux_sel = "11" -> Addr3 ("011")
    constant C_ADDR1 : STD_LOGIC_VECTOR(2 downto 0) := "001";
    constant C_ADDR2 : STD_LOGIC_VECTOR(2 downto 0) := "010";
    constant C_ADDR3 : STD_LOGIC_VECTOR(2 downto 0) := "011";

    -- UUT Input Signals
    signal clk        : STD_LOGIC := '0';
    signal nrst        : STD_LOGIC := '1';
    signal Enb        : STD_LOGIC := '0';
    signal opcode     : STD_LOGIC_VECTOR (3 downto 0) := "1111";
    signal Addr1      : STD_LOGIC_VECTOR (2 downto 0) := C_ADDR1;
    signal Addr2      : STD_LOGIC_VECTOR (2 downto 0) := C_ADDR2;
    signal Addr3      : STD_LOGIC_VECTOR (2 downto 0) := C_ADDR3;

    -- UUT Output Signals
    signal Dout       : STD_LOGIC_VECTOR (7 downto 0);
    signal flag_zero  : STD_LOGIC;
    signal flag_sign  : STD_LOGIC;
    signal flag_carry : STD_LOGIC;
    signal flag_ovf   : STD_LOGIC;

    -- Waveform Label Signal for Easy Debugging in ISim
    signal current_op : string(1 to 12) := "RESET       ";

    -- VHDL-93 compatible 8-bit std_logic_vector to hex string converter
    function to_hex8(slv : STD_LOGIC_VECTOR(7 downto 0)) return string is
        variable res    : string(1 to 2);
        variable nibble : STD_LOGIC_VECTOR(3 downto 0);
    begin
        for i in 0 to 1 loop
            nibble := slv(7 - i*4 downto 4 - i*4);
            case nibble is
                when "0000" => res(i+1) := '0';
                when "0001" => res(i+1) := '1';
                when "0010" => res(i+1) := '2';
                when "0011" => res(i+1) := '3';
                when "0100" => res(i+1) := '4';
                when "0101" => res(i+1) := '5';
                when "0110" => res(i+1) := '6';
                when "0111" => res(i+1) := '7';
                when "1000" => res(i+1) := '8';
                when "1001" => res(i+1) := '9';
                when "1010" => res(i+1) := 'A';
                when "1011" => res(i+1) := 'B';
                when "1100" => res(i+1) := 'C';
                when "1101" => res(i+1) := 'D';
                when "1110" => res(i+1) := 'E';
                when "1111" => res(i+1) := 'F';
                when others => res(i+1) := 'X';
            end case;
        end loop;
        return res;
    end function;

begin

    -- Instantiate the Unit Under Test (UUT)
    UUT : system_top
        port map (
            clk        => clk,
            nrst        => nrst,
            Enb        => Enb,
            opcode     => opcode,
            Addr1      => Addr1,
            Addr2      => Addr2,
            Addr3      => Addr3,
            Dout       => Dout,
            flag_zero  => flag_zero,
            flag_sign  => flag_sign,
            flag_carry => flag_carry,
            flag_ovf   => flag_ovf
        );

    -- 100 MHz Clock Generation
    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Stimulus and Self-Checking Verification Process for All Opcodes
    stim_proc : process

        -- Executes one ALU instruction and completes the Enb handshake
        procedure run_instruction (
            constant op_code  : in STD_LOGIC_VECTOR(3 downto 0);
            constant a1       : in STD_LOGIC_VECTOR(2 downto 0);
            constant a2       : in STD_LOGIC_VECTOR(2 downto 0);
            constant a3       : in STD_LOGIC_VECTOR(2 downto 0);
            constant wf_label : in string(1 to 12)
        ) is
        begin
            current_op <= wf_label;
            Addr1      <= a1;
            Addr2      <= a2;
            Addr3      <= a3;
            opcode     <= op_code;
            Enb        <= '1';
            wait for 6 * CLK_PERIOD; -- S0 -> S1 -> S2 -> (S3 -> S4) -> S5_WRITEBACK -> S6_DONE

            Enb        <= '0';
            wait for 1 * CLK_PERIOD; -- S6_DONE -> S0_IDLE
        end procedure;

        -- Reads back Addr3 ("011") using NOP/Read ("1111") and checks Dout
        procedure check_addr3 (
            constant expected_dout : in STD_LOGIC_VECTOR(7 downto 0);
            constant op_label      : in string
        ) is
        begin
            current_op <= "1111_NOP    ";
            Addr1      <= C_ADDR3;
            Addr2      <= C_ADDR2;
            Addr3      <= C_ADDR3;
            opcode     <= "1111";
            Enb        <= '1';
            wait for 3 * CLK_PERIOD; -- Dout holds RAM[Addr1] = RAM[3]

            assert (Dout = expected_dout)
                report "MISMATCH on " & op_label &
                       " | Expected Dout = 0x" & to_hex8(expected_dout) &
                       ", Got = 0x" & to_hex8(Dout)
                severity warning;

            if (Dout = expected_dout) then
                report "PASS: " & op_label & " -> RAM[3] = 0x" & to_hex8(Dout)
                    severity note;
            end if;

            Enb <= '0';
            wait for 1 * CLK_PERIOD;

            -- Restore default MUX address mapping
            Addr1 <= C_ADDR1;
            Addr2 <= C_ADDR2;
            Addr3 <= C_ADDR3;
        end procedure;

    begin
        -- 1. Hold Reset Active
        current_op <= "RESET       ";
        nrst        <= '1';
        Enb        <= '0';
        Addr1      <= C_ADDR1;
        Addr2      <= C_ADDR2;
        Addr3      <= C_ADDR3;
        wait for 2 * CLK_PERIOD;

        nrst <= '0';

        -- 2. Seed Operands into RAM[1] (A = 0x06) and RAM[2] (B = 0x03) if RAM starts at 0x00
        if not C_RAM_PRELOADED then
            -- Load RAM[2] = 0x03 (3) via: 0 -> INC(1) -> SHL(2) -> INC(3)
            run_instruction("1001", C_ADDR2, C_ADDR2, C_ADDR2, "SEED_RAM    "); -- RAM[2] = 0x01
            run_instruction("0010", C_ADDR2, C_ADDR2, C_ADDR2, "SEED_RAM    "); -- RAM[2] = 0x02
            run_instruction("1001", C_ADDR2, C_ADDR2, C_ADDR2, "SEED_RAM    "); -- RAM[2] = 0x03

            -- Load RAM[1] = 0x06 (6) via: RAM[2] << 1 -> RAM[1]
            run_instruction("0010", C_ADDR2, C_ADDR2, C_ADDR1, "SEED_RAM    "); -- RAM[1] = 0x06
        end if;

        -- =========================================================================
        -- 3. Exhaustive Verification of All 11 ALU Opcodes (Table 1)
        --    Operands: A = RAM[Addr1="001"] = 0x06 (6), B = RAM[Addr2="010"] = 0x03 (3)
        --    Destination: RAM[Addr3="011"]
        -- =========================================================================

        -- [0000] Addition: ALU_out = A + B = 6 + 3 = 9 (0x09)
        run_instruction("0000", C_ADDR1, C_ADDR2, C_ADDR3, "0000_ADD    ");
        check_addr3(x"09", "0000 Addition (6 + 3)");

        -- [0001] Subtraction: ALU_out = A - B = 6 - 3 = 3 (0x03)
        run_instruction("0001", C_ADDR1, C_ADDR2, C_ADDR3, "0001_SUB    ");
        check_addr3(x"03", "0001 Subtraction (6 - 3)");

        -- [0010] Left Shift: ALU_out = A logical shifted left by 1 = 6 << 1 = 12 (0x0C)
        run_instruction("0010", C_ADDR1, C_ADDR2, C_ADDR3, "0010_SHL    ");
        check_addr3(x"0C", "0010 Left Shift (6 << 1)");

        -- [0011] Right Shift: ALU_out = A logical shifted right by 1 = 6 >> 1 = 3 (0x03)
        run_instruction("0011", C_ADDR1, C_ADDR2, C_ADDR3, "0011_SHR    ");
        check_addr3(x"03", "0011 Right Shift (6 >> 1)");

        -- [0100] Greater Than (True case: 6 > 3 -> 0x01)
        run_instruction("0100", C_ADDR1, C_ADDR2, C_ADDR3, "0100_GT_T   ");
        check_addr3(x"01", "0100 Greater Than True (6 > 3)");

        -- [0100] Greater Than (False case: 3 > 3 -> 0x00)
        run_instruction("0100", C_ADDR2, C_ADDR2, C_ADDR3, "0100_GT_F   ");
        check_addr3(x"00", "0100 Greater Than False (3 > 3)");

        -- [0101] Equal (False case: 6 = 3 -> 0x00)
        run_instruction("0101", C_ADDR1, C_ADDR2, C_ADDR3, "0101_EQ_F   ");
        check_addr3(x"00", "0101 Equal False (6 = 3)");

        -- [0101] Equal (True case: 3 = 3 -> 0x01)
        run_instruction("0101", C_ADDR2, C_ADDR2, C_ADDR3, "0101_EQ_T   ");
        check_addr3(x"01", "0101 Equal True (3 = 3)");

        -- [0110] Bitwise And: ALU_out = A and B = 6 and 3 = 2 (0x02)
        run_instruction("0110", C_ADDR1, C_ADDR2, C_ADDR3, "0110_AND    ");
        check_addr3(x"02", "0110 Bitwise And (6 AND 3)");

        -- [0111] Bitwise Or: ALU_out = A or B = 6 or 3 = 7 (0x07)
        run_instruction("0111", C_ADDR1, C_ADDR2, C_ADDR3, "0111_OR     ");
        check_addr3(x"07", "0111 Bitwise Or (6 OR 3)");

        -- [1000] Bitwise Not: ALU_out = not(A) = not(0x06) = 0xF9 (249)
        run_instruction("1000", C_ADDR1, C_ADDR2, C_ADDR3, "1000_NOT    ");
        check_addr3(x"F9", "1000 Bitwise Not (NOT 6)");

        -- [1001] Increment: ALU_out = A + 1 = 6 + 1 = 7 (0x07)
        run_instruction("1001", C_ADDR1, C_ADDR2, C_ADDR3, "1001_INC    ");
        check_addr3(x"07", "1001 Increment (6 + 1)");

        -- [1010] Decrement: ALU_out = A - 1 = 6 - 1 = 5 (0x05)
        run_instruction("1010", C_ADDR1, C_ADDR2, C_ADDR3, "1010_DEC    ");
        check_addr3(x"05", "1010 Decrement (6 - 1)");

        current_op <= "DONE        ";
        report "All 11 ALU opcodes (including comparison True/False cases) verified." severity note;
        wait;
    end process;

end Behavioral;