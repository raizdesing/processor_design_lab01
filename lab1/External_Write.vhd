
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity External_Write is
    Port (
        clk          : in  STD_LOGIC;
        w_rst        : in  STD_LOGIC;
        wrt_enb      : in  STD_LOGIC;

        data         : in  STD_LOGIC_VECTOR(7 downto 0);
        addr         : in  STD_LOGIC_VECTOR(2 downto 0);

        ew_data_out  : out STD_LOGIC_VECTOR(7 downto 0);
        wea_ew       : out STD_LOGIC;
        ew_addr_out  : out STD_LOGIC_VECTOR(2 downto 0);
        ew_enbl      : out STD_LOGIC
    );
end External_Write;


architecture Behavioral of External_Write is

    -- FSM state declaration
    type state_type is (IDLE, WRITE);

    signal present_state : state_type;
    signal next_state    : state_type;

    -- All binary combinations are valid for
    -- 8-bit data and 3-bit addresses.
    constant valid_data : STD_LOGIC := '1';
    constant valid_addr : STD_LOGIC := '1';

begin

    --------------------------------------------------
    -- PROCESS 1: State Register
    --------------------------------------------------

    State_Register : process(clk, w_rst)
    begin

        if w_rst = '0' then

            present_state <= IDLE;

        elsif rising_edge(clk) then

            present_state <= next_state;

        end if;

    end process State_Register;


    --------------------------------------------------
    -- PROCESS 2: Next State and Mealy Output Logic
    --------------------------------------------------

    Mealy_Logic : process(
        present_state,
        w_rst,
        wrt_enb,
        data,
        addr
    )
    begin

        -- Default assignments
        next_state   <= present_state;
        ew_enbl      <= '0';
        wea_ew       <= '0';
        ew_data_out  <= (others => '0');
        ew_addr_out  <= (others => '0');


        -- Reset has the highest priority
        if w_rst = '0' then

            next_state <= IDLE;

        else

            case present_state is

                --------------------------------------
                -- IDLE STATE
                --------------------------------------

                when IDLE =>

                    if wrt_enb = '1' and
                       valid_data = '1' and
                       valid_addr = '1' then

                        -- IDLE to WRITE transition

                        ew_enbl     <= '1';
                        ew_addr_out <= addr;
                        wea_ew      <= '1';
                        ew_data_out <= data;

                        next_state  <= WRITE;

                    else

                        -- IDLE self-loop

                        ew_enbl    <= '0';
                        wea_ew     <= '0';

                        next_state <= IDLE;

                    end if;


                --------------------------------------
                -- WRITE STATE
                --------------------------------------

                when WRITE =>

                    -- WRITE self-loop
                    -- Read back the written data

                    ew_addr_out <= addr;
                    wea_ew      <= '0';
                    ew_enbl     <= '1';

                    next_state  <= WRITE;


                --------------------------------------
                -- DEFAULT STATE
                --------------------------------------

                when others =>

                    next_state <= IDLE;

            end case;

        end if;

    end process Mealy_Logic;

end Behavioral;
