module pinaka_tb;

reg clk ;
reg pclk ;
reg rst ;

reg SPI_MISO ;
reg UART_rx ;

wire I2C_sda ;
wire I2C_scl ;

wire SPI_MOSI ;
wire SPI_sclk ;
wire SPI_ss ;

wire UART_tx ;
		
pinaka  top_instance (

.clk(clk) ,
.rst(rst) ,
.pclk(pclk) ,
.I2C_sda(I2C_sda) ,
.I2C_scl(I2C_scl) ,
.SPI_MISO(SPI_MISO) ,
.SPI_MOSI(SPI_MOSI) ,
.SPI_sclk(SPI_sclk) ,
.SPI_ss(SPI_ss) ,
.UART_rx(UART_rx) ,
.UART_tx(UART_tx)

) ;

initial begin
$shm_open("wave.shm") ;
$shm_probe("ACTMF") ;
end

initial begin
clk = 0 ;
forever #5 clk = ~clk ;
end

initial begin

rst=1 ;#10
 
rst=0; #81000
$finish;
end

//always #50 pte_resp_valid = ~pte_resp_valid ;
endmodule

