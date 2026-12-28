
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity moore_control_unit is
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
end entity moore_control_unit;

architecture RTL of moore_control_unit is

    type state_type is (
        IDLE,
        READ_A,
        LATCH_A,
        DECODE,
        READ_B,
        EXCT_N_STOR,
        READ_STORED
    );

    signal current_state, next_state : state_type;
    signal saved_opcode : std_logic_vector(3 downto 0);

    -- Opcode A classification
    function is_opcode_a(
        opcode_in : std_logic_vector(3 downto 0)
    ) return boolean is
    begin
        case opcode_in is
            when "0010" | "0011" | "1000" |
                 "1001" | "1010" =>
                return true;

            when others =>
                return false;
        end case;
    end function;

    -- Opcode B classification
    function is_opcode_b(
        opcode_in : std_logic_vector(3 downto 0)
    ) return boolean is
    begin
        case opcode_in is
            when "0000" | "0001" | "0100" |
                 "0101" | "0110" | "0111" =>
                return true;

            when others =>
                return false;
        end case;
    end function;

begin

    --------------------------------------------------
    -- PROCESS 1: State register and opcode register
    --------------------------------------------------

    process (clk, nrst)
    begin
        if nrst = '0' then

            current_state <= IDLE;
            saved_opcode  <= "0000";

        elsif rising_edge(clk) then

            current_state <= next_state;

            -- Save the opcode when execution begins
            if current_state = IDLE and
               next_state = READ_A then

                saved_opcode <= Opcode;

            end if;

        end if;
    end process;

    --------------------------------------------------
    -- PROCESS 2: Next-state logic
    --------------------------------------------------

    process (current_state, Enb, Opcode, saved_opcode)
    begin

        -- Default: remain in current state
        next_state <= current_state;

        case current_state is

            when IDLE =>

                if Enb = '1' and
                   (is_opcode_a(Opcode) or
                    is_opcode_b(Opcode)) then

                    next_state <= READ_A;

                else

                    next_state <= IDLE;

                end if;

            when READ_A =>

                next_state <= LATCH_A;

            when LATCH_A =>

                next_state <= DECODE;

            when DECODE =>

                if is_opcode_a(saved_opcode) then

                    next_state <= EXCT_N_STOR;

                elsif is_opcode_b(saved_opcode) then

                    next_state <= READ_B;

                else

                    next_state <= IDLE;

                end if;

            when READ_B =>

                next_state <= EXCT_N_STOR;

            when EXCT_N_STOR =>

                next_state <= READ_STORED;

            when READ_STORED =>

                next_state <= READ_STORED;

        end case;
    end process;

    --------------------------------------------------
    -- PROCESS 3: Moore output logic
    --------------------------------------------------

    process (current_state, saved_opcode)
    begin

        -- Default output values
        Reg_enbl <= '0';
        Mux_sel  <= "00";
        Wea      <= '0';
        OP       <= "0000";

        case current_state is

            when IDLE =>

                Mux_sel  <= "00";
                Wea      <= '0';

            when READ_A =>

                Reg_enbl <= '0';
                Mux_sel  <= "01";
                Wea      <= '0';

            when LATCH_A =>

                Reg_enbl <= '1';
                Mux_sel  <= "01";
                Wea      <= '0';

            when DECODE =>

                Reg_enbl <= '0';
                Mux_sel  <= "01";
                Wea      <= '0';

            when READ_B =>

                Mux_sel  <= "10";
                Wea      <= '0';

            when EXCT_N_STOR =>

                OP       <= saved_opcode;
                Mux_sel  <= "11";
                Wea      <= '1';

            when READ_STORED =>

                Mux_sel  <= "11";
                Wea      <= '0';

        end case;
    end process;

end architecture RTL;
