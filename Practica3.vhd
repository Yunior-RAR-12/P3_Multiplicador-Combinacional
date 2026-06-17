library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL; 

entity Practica3 is
    Port ( 
        A         : in  STD_LOGIC_VECTOR (3 downto 0); 
        B         : in  STD_LOGIC_VECTOR (3 downto 0); 
        Display_1 : out STD_LOGIC_VECTOR (6 downto 0); -- Unidades (bits 3 a 0)
        Display_2 : out STD_LOGIC_VECTOR (6 downto 0)  -- Decenas/Hex (bits 7 a 4)
    );
end Practica3;

architecture Behavioral of Practica3 is
    -- El producto de 4x4 bits requiere 8 bits
    signal producto : STD_LOGIC_VECTOR (7 downto 0);
begin
    -- 1. Multiplicación directa
    producto <= A * B;

    -- 2. Decodificador para Display 1 (Nibble Bajo)
    process(producto)
    begin
        case producto(3 downto 0) is
            -- Segmentos:      gfedcba
            

            when "0000" => Display_2 <= "0111111"; -- 0
            when "0001" => Display_2 <= "0000110"; -- 1
            when "0010" => Display_2 <= "1011011"; -- 2
            when "0011" => Display_2 <= "1001111"; -- 3
            when "0100" => Display_2 <= "1100110"; -- 4
            when "0101" => Display_2 <= "1101101"; -- 5
            when "0110" => Display_2 <= "1111101"; -- 6
            when "0111" => Display_2 <= "0000111"; -- 7
            when "1000" => Display_2 <= "1111111"; -- 8
            when "1001" => Display_2 <= "1101111"; -- 9
            when "1010" => Display_2 <= "1110111"; -- A
            when "1011" => Display_2 <= "1111100"; -- b
            when "1100" => Display_2 <= "0111001"; -- C
            when "1101" => Display_2 <= "1011110"; -- d
            when "1110" => Display_2 <= "1111001"; -- E
            when "1111" => Display_2 <= "1110001"; -- F
            when others => Display_2 <= "0000000"; -- Apagado
        end case;
    end process;

    -- 3. Decodificador para Display 2
    process(producto)
    begin
        case producto(7 downto 4) is
            -- Segmentos:      gfedcba
            when "0000" => Display_1 <= "0111111"; -- 0
            when "0001" => Display_1 <= "0000110"; -- 1
            when "0010" => Display_1 <= "1011011"; -- 2
            when "0011" => Display_1 <= "1001111"; -- 3
            when "0100" => Display_1 <= "1100110"; -- 4
            when "0101" => Display_1 <= "1101101"; -- 5
            when "0110" => Display_1 <= "1111101"; -- 6
            when "0111" => Display_1 <= "0000111"; -- 7
            when "1000" => Display_1 <= "1111111"; -- 8
            when "1001" => Display_1 <= "1101111"; -- 9
            when "1010" => Display_1 <= "1110111"; -- A
            when "1011" => Display_1 <= "1111100"; -- b
            when "1100" => Display_1 <= "0111001"; -- C
            when "1101" => Display_1 <= "1011110"; -- d
            when "1110" => Display_1 <= "1111001"; -- E
            when "1111" => Display_1 <= "1110001"; -- F
            when others => Display_1 <= "0000000"; -- Apagado
        end case;
    end process;
end Behavioral;