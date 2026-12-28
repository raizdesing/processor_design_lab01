library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux4to1_3bit is
end tb_mux4to1_3bit;

architecture sim of tb_mux4to1_3bit is

    -- Component Declaration for the Unit Under Test (UUT)
    component mux4to1_3bit
        Port (
            sel      : in  STD_LOGIC_VECTOR (1 downto 0);
            addr1    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr2    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr3    : in  STD_LOGIC_VECTOR (2 downto 0);
            addr_out : out STD_LOGIC_VECTOR (2 downto 0)
        );
    end component;

    -- Testbench Signals
    signal sel_tb      : STD_LOGIC_VECTOR (1 downto 0) := (others => '0');
    signal addr1_tb    : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal addr2_tb    : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal addr3_tb    : STD_LOGIC_VECTOR (2 downto 0) := (others => '0');
    signal addr_out_tb : STD_LOGIC_VECTOR (2 downto 0);

begin

    -- Instantiate the UUT
    uut: mux4to1_3bit
        port map (
            sel      => sel_tb,
            addr1    => addr1_tb,
            addr2    => addr2_tb,
            addr3    => addr3_tb,
            addr_out => addr_out_tb
        );

    -- Stimulus and Self-Checking Process
    stim_proc: process
    begin
        -- Set distinct non-zero values on each data input
        addr1_tb <= "011";
        addr2_tb <= "101";
        addr3_tb <= "110";

        -- 1. Select "00" (Default -> "000")
        sel_tb <= "00";
        wait for 10 ns;
        assert (addr_out_tb = "000")
            report "FAIL: sel = 00 expected addr_out = 000" severity error;

        -- 2. Select "01" (Route addr1 -> "011")
        sel_tb <= "01";
        wait for 10 ns;
        assert (addr_out_tb = addr1_tb)
            report "FAIL: sel = 01 expected addr_out = addr1 (011)" severity error;

        -- 3. Select "10" (Route addr2 -> "101")
        sel_tb <= "10";
        wait for 10 ns;
        assert (addr_out_tb = addr2_tb)
            report "FAIL: sel = 10 expected addr_out = addr2 (101)" severity error;

        -- 4. Select "11" (Route addr3 -> "110")
        sel_tb <= "11";
        wait for 10 ns;
        assert (addr_out_tb = addr3_tb)
            report "FAIL: sel = 11 expected addr_out = addr3 (110)" severity error;

        -- 5. Verify dynamic tracking when selected input changes
        sel_tb   <= "01";
        addr1_tb <= "111";
        wait for 10 ns;
        assert (addr_out_tb = "111")
            report "FAIL: addr_out did not track updated addr1 (111)" severity error;

        -- 6. Verify 'when others' branch with unknown select bits
        sel_tb <= "XX";
        wait for 10 ns;
        assert (addr_out_tb = "000")
            report "FAIL: sel = XX (others) expected addr_out = 000" severity error;

        report "SIMULATION COMPLETE: All mux4to1_3bit tests passed." severity note;
        wait; -- Stop simulation cleanly
    end process;

end sim;