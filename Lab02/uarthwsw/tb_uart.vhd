library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_uart is
end entity tb_uart;

architecture sim of tb_uart is

    -- Component declaration for the Unit Under Test (UUT)
    component uarthwsw
        port(
            CLOCK_50         : in std_logic;
            DRAM_ADDR        : out   std_logic_vector(12 downto 0);
            DRAM_BA          : out   std_logic_vector(1 downto 0);
            DRAM_CAS_N       : out   std_logic;
            DRAM_CKE         : out   std_logic;
            DRAM_CLK         : out   std_logic;
            DRAM_CS_N        : out   std_logic;
            DRAM_DQ          : inout std_logic_vector(15 downto 0);
            DRAM_LDQM        : out   std_logic;
            DRAM_RAS_N       : out   std_logic;
            DRAM_UDQM        : out   std_logic;
            DRAM_WE_N        : out   std_logic;
            HEX0_N           : out std_logic_vector(6 downto 0);
            HEX1_N           : out std_logic_vector(6 downto 0);
            HEX2_N           : out std_logic_vector(6 downto 0);
            HEX3_N           : out std_logic_vector(6 downto 0);
            HEX4_N           : out std_logic_vector(6 downto 0);
            HEX5_N           : out std_logic_vector(6 downto 0);
            KEY_N            : in std_logic_vector(3 downto 0);
            LEDR             : out std_logic_vector(9 downto 0);
            SW               : in std_logic_vector(9 downto 0);
            VGA_B            : out std_logic_vector(7 downto 0);
            VGA_BLANK_N      : out std_logic;
            VGA_CLK          : out std_logic;
            VGA_G            : out std_logic_vector(7 downto 0);
            VGA_HS           : out std_logic;
            VGA_R            : out std_logic_vector(7 downto 0);
            VGA_SYNC_N       : out std_logic;
            VGA_VS           : out std_logic;
            GPIO_0           : inout std_logic_vector(35 downto 0);
            GPIO_1           : inout std_logic_vector(35 downto 0);
            HPS_DDR3_ADDR    : out   std_logic_vector(14 downto 0);
            HPS_DDR3_BA      : out   std_logic_vector(2 downto 0);
            HPS_DDR3_CAS_N   : out   std_logic;
            HPS_DDR3_CK_N    : out   std_logic;
            HPS_DDR3_CK_P    : out   std_logic;
            HPS_DDR3_CKE     : out   std_logic;
            HPS_DDR3_CS_N    : out   std_logic;
            HPS_DDR3_DM      : out   std_logic_vector(3 downto 0);
            HPS_DDR3_DQ      : inout std_logic_vector(31 downto 0);
            HPS_DDR3_DQS_N   : inout std_logic_vector(3 downto 0);
            HPS_DDR3_DQS_P   : inout std_logic_vector(3 downto 0);
            HPS_DDR3_ODT     : out   std_logic;
            HPS_DDR3_RAS_N   : out   std_logic;
            HPS_DDR3_RESET_N : out   std_logic;
            HPS_DDR3_RZQ     : in    std_logic;
            HPS_DDR3_WE_N    : out   std_logic;
            HPS_I2C1_SCLK    : inout std_logic;
            HPS_I2C1_SDAT    : inout std_logic;
            HPS_SD_CLK       : out   std_logic;
            HPS_SD_CMD       : inout std_logic;
            HPS_SD_DATA      : inout std_logic_vector(3 downto 0);
            HPS_UART_RX      : inout std_logic;
            HPS_UART_TX      : inout std_logic
        );
    end component;

    -- Testbench signals
    signal clk_50 : std_logic := '0';
    signal key_n  : std_logic_vector(3 downto 0) := "1111";
    signal sw     : std_logic_vector(9 downto 0) := (others => '0');
    
    -- Unconnected/dummy board outputs
    signal dram_addr : std_logic_vector(12 downto 0);
    signal dram_ba   : std_logic_vector(1 downto 0);
    signal dram_cas_n, dram_cke, dram_clk, dram_cs_n, dram_ldqm, dram_ras_n, dram_udqm, dram_we_n : std_logic;
    signal dram_dq   : std_logic_vector(15 downto 0);
    signal hex0, hex1, hex2, hex3, hex4, hex5 : std_logic_vector(6 downto 0);
    signal ledr      : std_logic_vector(9 downto 0);
    signal vga_b, vga_g, vga_r : std_logic_vector(7 downto 0);
    signal vga_blank_n, vga_clk, vga_hs, vga_sync_n, vga_vs : std_logic;
    signal gpio_0, gpio_1 : std_logic_vector(35 downto 0);
    signal hps_ddr3_addr : std_logic_vector(14 downto 0);
    signal hps_ddr3_ba   : std_logic_vector(2 downto 0);
    signal hps_ddr3_cas_n, hps_ddr3_ck_n, hps_ddr3_ck_p, hps_ddr3_cke, hps_ddr3_cs_n : std_logic;
    signal hps_ddr3_dm   : std_logic_vector(3 downto 0);
    signal hps_ddr3_dq   : std_logic_vector(31 downto 0);
    signal hps_ddr3_dqs_n, hps_ddr3_dqs_p : std_logic_vector(3 downto 0);
    signal hps_ddr3_odt, hps_ddr3_ras_n, hps_ddr3_reset_n, hps_ddr3_we_n : std_logic;
    signal hps_ddr3_rzq  : std_logic := '0';
    signal hps_i2c1_sclk, hps_i2c1_sdat, hps_sd_clk, hps_sd_cmd : std_logic;
    signal hps_sd_data   : std_logic_vector(3 downto 0);
    signal hps_uart_rx   : std_logic := '1'; -- Default UART line idle state is High
    signal hps_uart_tx   : std_logic;

    -- Clock period constant (50 MHz = 20 ns)
    constant CLK_PERIOD : time := 20 ns;

begin

    -- Instantiate the Unit Under Test (UUT)
    uut: uarthwsw
        port map (
            CLOCK_50         => clk_50,
            DRAM_ADDR        => dram_addr,
            DRAM_BA          => dram_ba,
            DRAM_CAS_N       => dram_cas_n,
            DRAM_CKE         => dram_cke,
            DRAM_CLK         => dram_clk,
            DRAM_CS_N        => dram_cs_n,
            DRAM_DQ          => dram_dq,
            DRAM_LDQM        => dram_ldqm,
            DRAM_RAS_N       => dram_ras_n,
            DRAM_UDQM        => dram_udqm,
            DRAM_WE_N        => dram_we_n,
            HEX0_N           => hex0,
            HEX1_N           => hex1,
            HEX2_N           => hex2,
            HEX3_N           => hex3,
            HEX4_N           => hex4,
            HEX5_N           => hex5,
            KEY_N            => key_n,
            LEDR             => ledr,
            SW               => sw,
            VGA_B            => vga_b,
            VGA_BLANK_N      => vga_blank_n,
            VGA_CLK          => vga_clk,
            VGA_G            => vga_g,
            VGA_HS           => vga_hs,
            VGA_R            => vga_r,
            VGA_SYNC_N       => vga_sync_n,
            VGA_VS           => vga_vs,
            GPIO_0           => gpio_0,
            GPIO_1           => gpio_1,
            HPS_DDR3_ADDR    => hps_ddr3_addr,
            HPS_DDR3_BA      => hps_ddr3_ba,
            HPS_DDR3_CAS_N   => hps_ddr3_cas_n,
            HPS_DDR3_CK_N    => hps_ddr3_ck_n,
            HPS_DDR3_CK_P    => hps_ddr3_ck_p,
            HPS_DDR3_CKE     => hps_ddr3_cke,
            HPS_DDR3_CS_N    => hps_ddr3_cs_n,
            HPS_DDR3_DM      => hps_ddr3_dm,
            HPS_DDR3_DQ      => hps_ddr3_dq,
            HPS_DDR3_DQS_N   => hps_ddr3_dqs_n,
            HPS_DDR3_DQS_P   => hps_ddr3_dqs_p,
            HPS_DDR3_ODT     => hps_ddr3_odt,
            HPS_DDR3_RAS_N   => hps_ddr3_ras_n,
            HPS_DDR3_RESET_N => hps_ddr3_reset_n,
            HPS_DDR3_RZQ     => hps_ddr3_rzq,
            HPS_DDR3_WE_N    => hps_ddr3_we_n,
            HPS_I2C1_SCLK    => hps_i2c1_sclk,
            HPS_I2C1_SDAT    => hps_i2c1_sdat,
            HPS_SD_CLK       => sd_clk_dummy, -- mapped or handled
            HPS_SD_CMD       => hps_sd_cmd,
            HPS_SD_DATA      => hps_sd_data,
            HPS_UART_RX      => hps_uart_rx,
            HPS_UART_TX      -> hps_uart_tx
        );

    -- Clock Generation Process
    clk_process : process
    begin
        clk_50 <= '0';
        wait for CLK_PERIOD / 2;
        clk_50 <= '1';
        wait for CLK_PERIOD / 2;
    end process;

    -- Stimulus Process
    stim_proc : process
        
        -- Procedure to send a UART byte frame (300 Baud -> ~3.33ms per bit)
        -- Format: Start bit (0) + 8 Data bits (LSB first) + Stop bit (1)
        procedure send_uart_byte(byte_val : std_logic_vector(7 downto 0)) is
            constant BIT_TIME : time := 3.333 ms; -- Matches 300 Baud
        begin
            -- 1. Start Bit (Low)
            hps_uart_rx <= '0';
            wait for BIT_TIME;
            
            -- 2. Data Bits (LSB to MSB)
            for i in 0 to 7 loop
                hps_uart_rx <= byte_val(i);
                wait for BIT_TIME;
            end loop;
            
            -- 3. Stop Bit (High)
            hps_uart_rx <= '1';
            wait for BIT_TIME;
        end procedure;

    begin
        -- Initial Reset sequence
        key_n(0) <= '0';
        sw(9)    <= '0'; -- SW(9) = 0 routes UART to FPGA soft logic as specified in lab[cite: 1]
        wait for 100 ns;
        key_n(0) <= '1'; -- Release reset
        
        -- Wait for system to stabilize
        wait for 2 ms;
        
        -- Send ASCII character 'A' (0x41 = "01000001") via simulated UART RX
        -- In LSB-first transmission order: 1, 0, 0, 0, 0, 0, 1, 0
        report "Sending UART character 'A'..." severity note;
        send_uart_byte("01000001");
        
        -- Wait between characters
        wait for 10 ms;
        
        -- Send ASCII character 'B' (0x42 = "01000010")
        report "Sending UART character 'B'..." severity note;
        send_uart_byte("01000010");
        
        -- Keep simulation running to observe behavior
        wait for 50 ms;
        report "Simulation finished successfully." severity note;
        wait;
    end process;

end architecture sim;