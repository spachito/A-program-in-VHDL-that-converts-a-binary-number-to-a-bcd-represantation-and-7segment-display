library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_top_level is
end entity;

architecture sim of tb_top_level is
    signal SW  : std_logic_vector(3 downto 0) := (others => '0');
    signal LED : std_logic_vector(0 downto 0);
    signal AN  : std_logic_vector(3 downto 0);
    signal SEG : std_logic_vector(6 downto 0);

    
    type seg_lut_t is array (0 to 9) of std_logic_vector(6 downto 0);
    constant SEG_LUT : seg_lut_t := (
        0 => "0000001",
        1 => "1001111",
        2 => "0010010",
        3 => "0000110",
        4 => "1001100",
        5 => "0100100",
        6 => "0100000",
        7 => "0001111",
        8 => "0000000",
        9 => "0000100"
    );
begin

    dut : entity work.top_level
        port map(
            SW  => SW,
            LED => LED,
            AN  => AN,
            SEG => SEG
        );

    stim : process
        variable i       : integer;
        variable tens    : integer;
        variable ones    : integer;
        variable exp_led : std_logic;
    begin
        for i in 0 to 15 loop
            SW <= std_logic_vector(to_unsigned(i, 4));
            wait for 10 ns;

            tens := i / 10;      
            ones := i mod 10;    

            if tens = 0 then
                exp_led := '0';
            else
                exp_led := '1';
            end if;

            assert AN = "0001"
                report "AN mismatch (expected AN0='1') for input " & integer'image(i)
                severity error;

            assert LED(0) = exp_led
                report "LED(0) mismatch for input " & integer'image(i)
                severity error;

            assert SEG = SEG_LUT(ones)
                report "SEG mismatch for input " & integer'image(i)
                severity error;

            wait for 10 ns;
        end loop;

        report "Simulation finished successfully." severity note;
        wait;
    end process;

end architecture;
