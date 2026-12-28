library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mux2 is
	
    Port (
        X       : in  STD_LOGIC_VECTOR(2 downto 0);
        Y       : in  STD_LOGIC_VECTOR(2 downto 0);
        mux_sel : in  STD_LOGIC;
        mux_out : out STD_LOGIC_VECTOR(2 downto 0)
    );
end Mux2;

architecture Behavioral of Mux2 is
begin
    mux_out <= X when mux_sel = '0' else Y;
end Behavioral;