library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_control_unit is
-- Testbench entity has no ports
end tb_control_unit;

architecture Behavioral of tb_control_unit is

    -- Component Declaration for the Unit Under Test (UUT)
    component control_unit
        Port (
            clk     : in  STD_LOGIC;
            rst     : in  STD_LOGIC;
            ena     : in  STD_LOGIC;
            opcode  : in  STD_LOGIC_VECTOR (3 downto 0);
            mux_sel : out STD_LOGIC_VECTOR (1 downto 0);
            wea     : out STD_LOGIC_VECTOR (0 downto 0);
            reg_en  : out STD_LOGIC;
            alu_op  : out STD_LOGIC_VECTOR (3 downto 0)
        );
    end component;

    -- Inputs
    signal clk    : STD_LOGIC := '0';
    signal rst    : STD_LOGIC := '0';
    signal ena    : STD_LOGIC := '0';
    signal opcode : STD_LOGIC_VECTOR (3 downto 0) := (others => '0');

    -- Outputs
    signal mux_sel : STD_LOGIC_VECTOR (1 downto 0);
    signal wea     : STD_LOGIC_VECTOR (0 downto 0);
    signal reg_en  : STD_LOGIC;
    signal alu_op  : STD_LOGIC_VECTOR (3 downto 0);

    -- Clock period definition (100 MHz)
    constant CLK_PERIOD : time := 10 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: control_unit
        Port map (
            clk     => clk,
            rst     => rst,
            ena     => ena,
            opcode  => opcode,
            mux_sel => mux_sel,
            wea     => wea,
            reg_en  => reg_en,
            alu_op  => alu_op
        );

    -- Clock generation process
    clk_process : process
    begin
        clk <= '0';
        wait for CLK_PERIOD / 2;
        clk <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Stimulus process
    stim_proc: process
    begin
        -- 1. Hold Reset for 2 clock cycles
        rst <= '1';
        ena <= '0';
        opcode <= "0000";
        wait for CLK_PERIOD * 2;
        
        rst <= '0';
        wait for CLK_PERIOD;

        -- 2. Test Two-Operand Instruction (e.g., opcode "0001")
        -- Expected path: IDLE -> MEM_READ -> DECODE_EXCT -> READ_EXCT -> WRITE_BK -> IDLE (5 cycles)
        opcode <= "0001";
        ena    <= '1';
        wait for CLK_PERIOD;
        ena    <= '0'; -- De-assert ena to allow future rising-edge detection
        wait for CLK_PERIOD * 5;

        -- 3. Test Single-Operand Instruction (e.g., opcode "0010")
        -- Expected path: IDLE -> MEM_READ -> DECODE_EXCT -> WRITE_BK -> IDLE (4 cycles, skips READ_EXCT)
        opcode <= "0010";
        ena    <= '1';
        wait for CLK_PERIOD;
        ena    <= '0';
        wait for CLK_PERIOD * 4;

        -- 4. Test Edge-Trigger Hold Behavior (keep ena high across multiple cycles)
        -- Expected: Runs once, then stays in IDLE without re-triggering
        opcode <= "1000";
        ena    <= '1';
        wait for CLK_PERIOD * 6;
        ena    <= '0';
        wait for CLK_PERIOD * 2;

        -- 5. Test Invalid/NOP Opcode ("1111")
        -- Expected path: IDLE -> MEM_READ -> DECODE_EXCT -> IDLE (aborts before WRITE_BK, wea stays '0')
        opcode <= "1111";
        ena    <= '1';
        wait for CLK_PERIOD;
        ena    <= '0';
        wait for CLK_PERIOD * 4;

        -- End simulation
        wait;
    end process;

end Behavioral;