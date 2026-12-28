library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_reg_buffer is
end tb_reg_buffer;

architecture sim of tb_reg_buffer is

    constant N          : integer := 8;
    constant CLK_PERIOD : time    := 10 ns;

    -- Component Declaration for the Unit Under Test (UUT)
    component reg_buffer
        generic (N : integer := 8);
        Port (
            clk : in  STD_LOGIC;
            en  : in  STD_LOGIC;
            clr : in  STD_LOGIC;
            d   : in  STD_LOGIC_VECTOR (N-1 downto 0);
            q   : out STD_LOGIC_VECTOR (N-1 downto 0)
        );
    end component;

    -- Testbench Signals
    signal clk_tb   : STD_LOGIC := '0';
    signal en_tb    : STD_LOGIC := '0';
    signal clr_tb   : STD_LOGIC := '0';
    signal d_tb     : STD_LOGIC_VECTOR (N-1 downto 0) := (others => '0');
    signal q_tb     : STD_LOGIC_VECTOR (N-1 downto 0);
    signal sim_done : boolean := false;

begin

    -- Instantiate the UUT
    uut: reg_buffer
        generic map (N => N)
        port map (
            clk => clk_tb,
            en  => en_tb,
            clr => clr_tb,
            d   => d_tb,
            q   => q_tb
        );

    -- Clock Generation Process (stops cleanly when sim_done is true)
    clk_proc: process
    begin
        while not sim_done loop
            clk_tb <= '0';
            wait for CLK_PERIOD / 2;
            clk_tb <= '1';
            wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    -- Stimulus and Self-Checking Process
    stim_proc: process
    begin
        -- 1. Asynchronous Reset Check (no clock edge required)
        clr_tb <= '1';
        en_tb  <= '1';
        d_tb   <= x"FF";
        wait for 2 ns;
        assert (q_tb = x"00")
            report "FAIL: Asynchronous clear did not immediately reset q to 0x00" severity error;

        -- 2. Reset Priority Over Rising Clock Edge
        wait until rising_edge(clk_tb);
        wait for 1 ns;
        assert (q_tb = x"00")
            report "FAIL: clr did not override rising clock edge with en = 1" severity error;

        -- Release reset on falling edge to avoid setup/hold race conditions
        wait until falling_edge(clk_tb);
        clr_tb <= '0';
        en_tb  <= '1';
        d_tb   <= x"A5";

        -- 3. Synchronous Load Check (en = 1)
        wait until rising_edge(clk_tb);
        wait for 1 ns;
        assert (q_tb = x"A5")
            report "FAIL: Register failed to load 0xA5 when en = 1" severity error;

        -- 4. Hold State Check (en = 0)
        wait until falling_edge(clk_tb);
        en_tb <= '0';
        d_tb  <= x"5A";
        wait until rising_edge(clk_tb);
        wait for 1 ns;
        assert (q_tb = x"A5")
            report "FAIL: Register overwrote stored value while en = 0" severity error;

        -- 5. Load New Value Check (en = 1)
        wait until falling_edge(clk_tb);
        en_tb <= '1';
        wait until rising_edge(clk_tb);
        wait for 1 ns;
        assert (q_tb = x"5A")
            report "FAIL: Register failed to load 0x5A when re-enabled" severity error;

        -- 6. Mid-Cycle Asynchronous Clear Check (while clk is low)
        wait until falling_edge(clk_tb);
        wait for 2 ns;
        clr_tb <= '1';
        wait for 2 ns;
        assert (q_tb = x"00")
            report "FAIL: Mid-cycle clr = 1 did not asynchronously clear output" severity error;

        report "SIMULATION COMPLETE: All reg_buffer tests passed." severity note;
        sim_done <= true; -- Stop clock generator
        wait;
    end process;

end sim;