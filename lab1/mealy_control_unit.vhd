
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mealy_control_unit is
    port (
        nrst     : in  std_logic;
        Opcode   : in  std_logic_vector(3 downto 0);
        Enb      : in  std_logic;
        clk      : in  std_logic;
        Reg_enbl : out std_logic;
        Mux_sel  : out std_logic_vector(1 downto 0);
        Wea      : out std_logic;
        OP       : out std_logic_vector(3 downto 0)
    );
end entity mealy_control_unit;

architecture RTL of mealy_control_unit is

    type state_type is (IDLE, READ, DECODE, EXECUTE, STORE);

    signal current_state, next_state : state_type;
    signal opcode_a, opcode_b : std_logic;

begin

    -- Opcode A classification
    opcode_a <= '1' when Opcode = "0010" or
                         Opcode = "0011" or
                         Opcode = "1000" or
                         Opcode = "1001" or
                         Opcode = "1010"
                    else '0';

    -- Opcode B classification
    opcode_b <= '1' when Opcode = "0000" or
                         Opcode = "0001" or
                         Opcode = "0100" or
                         Opcode = "0101" or
                         Opcode = "0110" or
                         Opcode = "0111"
                    else '0';

    -- Process 1: State register
    process (clk, nrst)
    begin
        if nrst = '0' then
            current_state <= IDLE;

        elsif rising_edge(clk) then
            current_state <= next_state;
        end if;
    end process;

    -- Process 2: Mealy next-state and output logic
    process (current_state, nrst, Enb, Opcode,
             opcode_a, opcode_b)
    begin

        -- Default values
        next_state <= current_state;
        Reg_enbl   <= '0';
        Mux_sel    <= "00";
        Wea        <= '0';
        OP         <= "0000";

        if nrst = '0' then
            next_state <= IDLE;

        else
            case current_state is

                -- IDLE STATE
                when IDLE =>

                    if Enb = '1' and
                       (opcode_a = '1' or opcode_b = '1') then

                        next_state <= READ;
                        Reg_enbl   <= '0';
                        Mux_sel    <= "01";
                        Wea        <= '0';

                    else
                        next_state <= IDLE;
                    end if;

                -- READ STATE
                when READ =>

                    next_state <= DECODE;
                    Reg_enbl   <= '1';
                    Mux_sel    <= "01";
                    Wea        <= '0';

                -- DECODE STATE
                when DECODE =>

                    if opcode_a = '1' then

                        next_state <= EXECUTE;
                        Reg_enbl   <= '0';
                        Mux_sel    <= "01";
                        Wea        <= '0';
                        OP         <= Opcode;

                    elsif opcode_b = '1' then

                        next_state <= EXECUTE;
                        Reg_enbl   <= '0';
                        Mux_sel    <= "10";
                        Wea        <= '0';
                        OP         <= Opcode;

                    else
                        next_state <= IDLE;
                    end if;

                -- EXECUTE STATE
                when EXECUTE =>

                    next_state <= STORE;
                    Reg_enbl   <= '0';
                    Mux_sel    <= "11";
                    Wea        <= '1';
                    OP         <= Opcode;

                -- STORE STATE
                when STORE =>

                    next_state <= STORE;
                    Reg_enbl   <= '0';
                    Mux_sel    <= "11";
                    Wea        <= '0';

            end case;
        end if;

    end process;

end architecture RTL;
