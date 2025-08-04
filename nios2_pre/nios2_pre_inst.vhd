	component nios2_pre is
		port (
			clk_clk   : in  std_logic                    := 'X'; -- clk
			leds_leds : out std_logic_vector(3 downto 0)         -- leds
		);
	end component nios2_pre;

	u0 : component nios2_pre
		port map (
			clk_clk   => CONNECTED_TO_clk_clk,   --  clk.clk
			leds_leds => CONNECTED_TO_leds_leds  -- leds.leds
		);

