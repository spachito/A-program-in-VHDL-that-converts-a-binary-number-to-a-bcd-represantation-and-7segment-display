library ieee;
use ieee.std_logic_1164.all;

entity top_level is
    port(
        SW  : in  std_logic_vector(3 downto 0); --i eisodos
        LED : out std_logic_vector(0 downto 0);  -- 1bit einai to bcd1
        AN  : out std_logic_vector(3 downto 0); 
        SEG : out std_logic_vector(6 downto 0)  
    );
end entity;

architecture structural of top_level is
    signal bcd1, bcd0 : std_logic_vector(3 downto 0);
begin

    u_bin2bcd : entity work.binary_to_bcd --instatiation 
        port map(
            bin  => SW,
            bcd1 => bcd1,
            bcd0 => bcd0
        );

    
    LED(0) <= bcd1(0); 

    u_bcd2seg : entity work.bcd_to_7seg --instatiation
        port map(
            bcd => bcd0,
            seg => SEG
        );

    
    AN <= "0001";

end architecture;
