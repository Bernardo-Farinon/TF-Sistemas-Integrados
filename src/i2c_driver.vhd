library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity i2c_driver is
    generic(
        A2 : std_logic := '0';
        A1 : std_logic := '0';
        A0 : std_logic := '0'
    );
    port(
        clock   : in  std_logic;                 
        reset   : in  std_logic;
        data_p  : in  std_logic_vector(7 downto 0);
        enable  : in  std_logic;
        busy    : out std_logic;
        scl     : out std_logic;
        sda     : inout std_logic
    );
end entity;

architecture rtl of i2c_driver is

    type state_type is (
        IDLE, START,
        SEND_ADDR, ADDR_ACK,
        SEND_DATA, DATA_ACK,
        STOP, DONE
    );
    signal state : state_type := IDLE;

    signal counter : unsigned(9 downto 0) := (others=>'0'); 
    signal scl_int : std_logic := '1';
    signal scl_prev : std_logic := '1';

    signal sda_drive_low : std_logic := '0'; 
    signal bit_index : integer range 0 to 7 := 0;

    signal data_reg  : std_logic_vector(7 downto 0);
    signal addr_byte : std_logic_vector(7 downto 0);

begin

    addr_byte <= "0111" & A2 & A1 & A0 & '0';  

    busy <= '1' when state /= IDLE else '0';
    scl  <= scl_int;
    sda  <= '0' when sda_drive_low='1' else 'Z';

    process(clock, reset)
    begin
        if reset='1' then
            counter <= (others=>'0');
            scl_int <= '1';
        elsif rising_edge(clock) then
            scl_prev <= scl_int;

            if counter = 999 then
                counter <= (others=>'0');
                scl_int <= not scl_int;
            else
                counter <= counter + 1;
            end if;
        end if;
    end process;

    process(clock, reset)
    begin
        if reset = '1' then
            state <= IDLE;
            sda_drive_low <= '0';
            bit_index <= 7;

        elsif rising_edge(clock) then

            if scl_prev='1' and scl_int='0' then

                case state is

                    when IDLE =>
                        sda_drive_low <= '0';
                        if enable='1' then
                            data_reg <= data_p;
                            state <= START;
                        end if;

                    when START =>
                        sda_drive_low <= '1';
                        state <= SEND_ADDR;
                        bit_index <= 7;

                    when SEND_ADDR =>
                        sda_drive_low <= (not addr_byte(bit_index));
                        if bit_index = 0 then
                            state <= ADDR_ACK;
                        else
                            bit_index <= bit_index - 1;
                        end if;

                    when ADDR_ACK =>
                        sda_drive_low <= '0';
                        state <= SEND_DATA;               
                        bit_index <= 7;

                    when SEND_DATA =>
                        sda_drive_low <= (not data_reg(bit_index));
                        if bit_index = 0 then
                            state <= DATA_ACK;
                        else
                            bit_index <= bit_index - 1;
                        end if;

                    when DATA_ACK =>
                        sda_drive_low <= '0';
                        state <= STOP;

                    when STOP =>
                        sda_drive_low <= '0';
                        state <= DONE;

                    when DONE =>
                        state <= IDLE;

                end case;
            end if;
        end if;
    end process;

end architecture;
