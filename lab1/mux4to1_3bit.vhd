library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux4to1_3bit is
    Port (
        sel		      : in  STD_LOGIC_VECTOR (1 downto 0);
        addr1    		: in  STD_LOGIC_VECTOR (2 downto 0);
        addr2    		: in  STD_LOGIC_VECTOR (2 downto 0);
        addr3    		: in  STD_LOGIC_VECTOR (2 downto 0);
        addr_out 		: out STD_LOGIC_VECTOR (2 downto 0)
    );
end mux4to1_3bit;

architecture Dataflow of mux4to1_3bit is
begin
    with sel select
        addr_out <= addr1 when "01",
                    addr2 when "10",
                    addr3 when "11",
                    "000" when others;
end Dataflow;