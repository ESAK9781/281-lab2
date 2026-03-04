----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/24/2026 04:56:30 PM
-- Design Name: 
-- Module Name: sevenseg_decoder_tb - Behavioral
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

entity sevenseg_decoder_tb is
--  Port ( );
end sevenseg_decoder_tb;

architecture test_bench of sevenseg_decoder_tb is
	
  -- declare the component of your top-level design
  component sevenseg_decoder is 
    Port ( i_Hex : in STD_LOGIC_VECTOR (3 downto 0) := x"0";
           o_seg_n : out STD_LOGIC_VECTOR (6 downto 0));
  end component;
  
  signal w_i_Hex : STD_LOGIC_VECTOR(3 downto 0);
  signal w_o_seg_n : STD_LOGIC_VECTOR(6 downto 0);
  -- create wire to connect button to 7SD enable (active-low)

  
begin
	-- PORT MAPS ----------------------------------------

	--	Port map: wire your component up to the switches and seven-segment display cathodes
	-----------------------------------------------------	
	
	U_SS_D : sevenseg_decoder
	   port map (
	       i_Hex => w_i_Hex,
	       o_seg_n => w_o_seg_n
	   );
	
	
	-- CONCURRENT STATEMENTS ----------------------------
	
	-- wire up active-low 7SD anode (active low) to button (active-high)
	-- display 7SD 0 only when button pushed
	-- other 7SD are kept off
	-----------------------------------------------------
	test_process : process
	begin
	
	   w_i_Hex <= x"4"; wait for 10 ns;
	       assert (w_o_seg_n = "0011001") report "Bad with 4" severity failure;
	   w_i_Hex <= x"5"; wait for 10 ns;
	       assert (w_o_seg_n = "0010010") report "Bad with 5" severity failure;
	   w_i_Hex <= x"7"; wait for 10 ns;
	       assert (w_o_seg_n = "1111000") report "Bad with 7" severity failure;
	   w_i_Hex <= x"8"; wait for 10 ns;
	       assert (w_o_seg_n = "0000000") report "Bad with 8" severity failure;
	   w_i_Hex <= x"A"; wait for 10 ns;
	       assert (w_o_seg_n = "0001000") report "Bad with A" severity failure;
	   w_i_Hex <= x"B"; wait for 10 ns;
	       assert (w_o_seg_n = "0000011") report "Bad with B" severity failure;
	   w_i_Hex <= x"F"; wait for 10 ns;
	       assert (w_o_seg_n = "0001110") report "Bad with F" severity failure;
	   wait;
	
	end process;
	
	
end test_bench;
