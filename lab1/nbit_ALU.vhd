library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity nbit_ALU is
    generic (
        N : INTEGER := 8
    );
    Port (
        A          : in  STD_LOGIC_VECTOR (N-1 downto 0);
        B          : in  STD_LOGIC_VECTOR (N-1 downto 0);
        op         : in  STD_LOGIC_VECTOR (3 downto 0);
        ALU_out    : out STD_LOGIC_VECTOR (N-1 downto 0);
		  
        flag_zero  : out STD_LOGIC;
        flag_sign  : out STD_LOGIC;
        flag_carry : out STD_LOGIC;
        flag_ovf   : out STD_LOGIC
    );
end nbit_ALU;

architecture arch_nbit_ALU of nbit_ALU is
begin
    process(A, B, op)
        variable temp_res : unsigned(N downto 0) := (others => '0');
        variable res_v    : unsigned(N-1 downto 0) := (others => '0');
        variable u_A, u_B : unsigned(N-1 downto 0);
        variable s_A, s_B : signed(N-1 downto 0);
        variable carry_v  : std_logic := '0';
        variable ovf_v    : std_logic := '0';
    begin
        u_A := unsigned(A);
        u_B := unsigned(B);
        s_A := signed(A);
        s_B := signed(B);
        carry_v := '0';
        ovf_v   := '0';

        case op is
            when "0000" => -- Addition: A + B
                temp_res := resize(u_A, N+1) + resize(u_B, N+1);
                res_v := temp_res(N-1 downto 0);
                carry_v := temp_res(N);
                if (A(N-1) = B(N-1)) and (std_logic(res_v(N-1)) /= A(N-1)) then
                    ovf_v := '1';
                end if;

            when "0001" => -- Subtraction: A - B
                temp_res := resize(u_A, N+1) - resize(u_B, N+1);
                res_v := temp_res(N-1 downto 0);
                carry_v := temp_res(N);
                if (A(N-1) /= B(N-1)) and (std_logic(res_v(N-1)) /= A(N-1)) then
                    ovf_v := '1';
                end if;

            when "0010" => -- Logical Shift Left by 1
                res_v := u_A sll 1;
                carry_v := A(N-1);

            when "0011" => -- Logical Shift Right by 1
                res_v := u_A srl 1;
                carry_v := A(0);

            when "0100" => -- Greater Than: A > B
                res_v := (others => '0');
                if s_A > s_B then
                    res_v(0) := '1';
                end if;

            when "0101" => -- Equal: A = B
                res_v := (others => '0');
                if A = B then
                    res_v(0) := '1';
                end if;

            when "0110" => -- Bitwise AND
                res_v := u_A and u_B;

            when "0111" => -- Bitwise OR
                res_v := u_A or u_B;

            when "1000" => -- Bitwise NOT
                res_v := not u_A;

            when "1001" => -- Increment: A + 1
                temp_res := resize(u_A, N+1) + 1;
                res_v := temp_res(N-1 downto 0);
                carry_v := temp_res(N);

            when "1010" => -- Decrement: A - 1
                temp_res := resize(u_A, N+1) - 1;
                res_v := temp_res(N-1 downto 0);
                carry_v := temp_res(N);

            when others =>
                res_v := (others => '0');
        end case;

        ALU_out <= std_logic_vector(res_v);

        -- Status flag evaluation
        flag_sign  <= res_v(N-1);
        flag_carry <= carry_v;
        flag_ovf   <= ovf_v;
        if res_v = (res_v'range => '0') then
            flag_zero <= '1';
        else
            flag_zero <= '0';
        end if;
    end process;
end arch_nbit_ALU;