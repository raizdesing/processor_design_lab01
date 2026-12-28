library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Mux1 is
    Port (
        X       : in  STD_LOGIC;
        Y       : in  STD_LOGIC;
        mux_sel : in  STD_LOGIC;
        mux_out : out STD_LOGIC
    );
end Mux1;

architecture Behavioral of Mux1 is
begin
    mux_out <= X when mux_sel = '0' else Y;
end Behavioral;