library ieee;
use ieee.std_logic_1164.all;

entity project1 is
	port (
		a, b: in std_logic;
		y: out std_logic
	);
end entity project1;

architecture rtl of project1 is
begin
	-- GPIO_0[0] PIN_AC18
	-- GPIO_0[1] PIN_Y17
	y <= a and b;
	
end architecture rtl;