library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity binary_to_bcd is
    Port (
        bin  : in  STD_LOGIC_VECTOR(3 downto 0); --arithmos eisodou 0 eos 15
        bcd1 : out STD_LOGIC_VECTOR(3 downto 0); --prota 4bit tis bcd
        bcd0 : out STD_LOGIC_VECTOR(3 downto 0)  --teleytaia 4bit tis bcd
    );
end binary_to_bcd;

architecture Behavioral of binary_to_bcd is
begin
    process(bin)
        variable v : unsigned(3 downto 0); 
        variable ones : unsigned(3 downto 0);
    begin
        v := unsigned(bin); --v pairnei timi tou bin 

        if v >= 10 then 
            bcd1 <= "0001";
            ones := v - 10;              
            bcd0 <= std_logic_vector(ones);
        else
            bcd1 <= "0000";
            bcd0 <= std_logic_vector(v); 
        end if;
    end process;
end Behavioral;
