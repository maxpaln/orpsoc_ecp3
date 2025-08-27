module rgmii ( 
  input  wire                clk_sync,
  input  wire                rst_n,
  input  wire [3:0]          rx_data,
  input  wire                rx_dv,
  input  wire                rx_clk,
  output wire  [3:0]         tx_data,
  output wire                tx_en,
  output wire                tx_clk
);

   wire clk_rgmii_sclk_rx /* synthesis syn_keep=1 */;
   wire [7:0] rgmii_Rx_data;
   wire [7:0] rgmii_Tx_data;
   wire  rgmii_fifo_rx2tx_empty;
   wire rgmii_fifo_rx2tx_full;
   reg rgmii_fifo_rx2tx_we;
   reg rgmii_fifo_rx2tx_re;
   
   rgmii_rx i_rgmii_rx (
     .clkin(rx_clk),
	 .reset(!rst_n),
	 .sclk(clk_rgmii_sclk_rx),
	 .datain(rx_data),
	 .q(rgmii_Rx_data)
   );

   
/*   rgmii_rx i_rgmii_rx (
     .clkin(rx_clk),
     .dcntl( ),
     .ready( ),
     .sclk(clk_rgmii_sclk_rx),
     .sync_clk(clk_sync), 
     .sync_reset(!rst_n),
     .update( ),
     .datain(rx_data),
     .q(rgmii_Rx_data)
   );
*/
   rgmii_tx i0_rgmii_tx (
     .clkout(tx_clk),
     .refclk(clk_rgmii_sclk_rx),
     .reset(!rst_n),
     .data(rgmii_Tx_data),
     .dout(tx_data)
   );

   // Simple pass-through FIFO
   rgmii_fifo_rx2tx i0_rgmii_fifo_rx2tx (
     .Data(rgmii_Rx_data),
     .Clock(clk_rgmii_sclk_rx),
     .WrEn(rgmii_fifo_rx2tx_we),
     .RdEn(rgmii_fifo_rx2tx_re),
     .Reset(!rst_n), 
     .Q(rgmii_Tx_data),
     .Empty(rgmii_fifo_rx2tx_empty),
     .Full(rgmii_fifo_rx2tx_full)
   );

   always@ (posedge clk_rgmii_sclk_rx or negedge rst_n)
     if (!rst_n) begin
       rgmii_fifo_rx2tx_we   <= 0;
       rgmii_fifo_rx2tx_re   <= 0;
     end else begin
       rgmii_fifo_rx2tx_re   <= !rgmii_fifo_rx2tx_empty;
       rgmii_fifo_rx2tx_we   <= rx_dv & !rgmii_fifo_rx2tx_full;
     end
   
   assign tx_en = rgmii_fifo_rx2tx_re;
   
endmodule
