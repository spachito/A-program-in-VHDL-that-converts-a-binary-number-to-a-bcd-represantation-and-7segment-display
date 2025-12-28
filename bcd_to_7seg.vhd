library ieee;
use ieee.std_logic_1164.all;

entity bcd_to_7seg is
    port(
        bcd : in  std_logic_vector(3 downto 0); --ta 4 teleftaia bit 0 eos 9
        seg : out std_logic_vector(6 downto 0)
    );
end entity;

architecture behavioral of bcd_to_7seg is
begin
    process(bcd)
    begin
        case bcd is
            when "0000" => seg <= "0000001"; --edo g kleisto kai ta alla a-f anoixta
            when "0001" => seg <= "1001111";
            when "0010" => seg <= "0010010";
            when "0011" => seg <= "0000110";
            when "0100" => seg <= "1001100";
            when "0101" => seg <= "0100100";
            when "0110" => seg <= "0100000";
            when "0111" => seg <= "0001111";
            when "1000" => seg <= "0000000";
            when "1001" => seg <= "0000100";
            when others => seg <= "1111111";
        end case;
    end process;
end architecture;
