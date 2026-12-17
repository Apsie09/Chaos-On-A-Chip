----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/11/2025 07:58:55 PM
-- Design Name: 
-- Module Name: psdp10 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity psdp10 is
    Port (
        CLK_S   : in  std_logic;                  -- избор на такт: 1=авто, 0=ръчен
        CLK_MAN : in  std_logic;                  -- ръчен тактов сигнал (бутон)
        CLK_A   : in  std_logic;                  -- 100 MHz бордов такт
        CLR     : in  std_logic;                  -- асинхронно нулиране
        Y       : out std_logic;                  -- псевдослучаен изход към PMOD
        Q       : out std_logic_vector(7 downto 0) -- долните 8 бита за LED
    );
end psdp10;

architecture Behavioral of psdp10 is

    -- вътрешен /действителен/ тактов сигнал за LFSR
    signal clock : std_logic := '0';

    -- вътрешен 10-битов регистър (N = 10)
    signal reg_q : std_logic_vector(9 downto 0) := "0000000001";

begin

    process (CLK_S, CLK_A, CLK_MAN, clock, CLR)
        constant modulus : integer := 10; 
        variable count   : integer := 0;
        variable feedback: std_logic;
    begin

        -- асинхронно нулиране / инициализация
        if CLR = '1' then
            reg_q <= "0000000001";  -- начално ненулево състояние
            clock <= '0';
            count := 0;

        else
            -- избор на източник за такт
            if (CLK_S = '1') then              -- автоматичен режим: делене на CLK_A
                if (CLK_A = '1' and CLK_A'event) then
                    if count = modulus - 1 then
                        count := 0;
                        clock <= '1';
                    else
                        count := count + 1;
                        clock <= '0';
                    end if;
                end if;
            else                                -- ръчен режим: такт от бутон
                clock <= CLK_MAN;
            end if;

            -- стъпка на LFSR при фронт на вътрешния такт
            if (clock = '1' and clock'event) then
                -- Полином x^10 + x^7 + 1 -> bit0 и bit3
                feedback := reg_q(0) xor reg_q(3);

                -- Изместване надясно, новият бит влиза в reg_q(9)
                reg_q(8 downto 0) <= reg_q(9 downto 1);
                reg_q(9)          <= feedback;
            end if;
        end if;
    end process;

    -- изходи: показваме само долните 8 бита на LED-овете
    Q <= reg_q(7 downto 0);
    Y <= reg_q(0);  -- псевдослучайният изход

end Behavioral;