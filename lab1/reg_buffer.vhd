library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity reg_buffer is
    generic (N : integer := 8);
    Port (
        clk : in  STD_LOGIC;
        en  : in  STD_LOGIC;
        clr : in  STD_LOGIC;
        d   : in  STD_LOGIC_VECTOR (N-1 downto 0);
        q   : out STD_LOGIC_VECTOR (N-1 downto 0)
    );
end reg_buffer;

architecture Behavioral of reg_buffer is
begin
    process(clk, clr)
    begin
        if clr = '0' then
            q <= (others => '0');
        elsif rising_edge(clk) then
            if en = '1' then
                q <= d;
            end if;
        end if;
    end process;
end Behavioral;