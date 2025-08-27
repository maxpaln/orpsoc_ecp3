//`define hasMxLonDBG 1;      // pin out MxL on debug port
// `define ext_wb_rst
//`define hasSPIonDBG 1;      // pin out SPI on debug port
`include "orpsoc-defines.v"

//`define hasDDR3B 1
`define hasSYSCLKO 1
`define hasUARTonDBG 1
`define hasUART_RX 1
module IP_LNB_Lattice_top # (
  parameter JTAG_DEBUG         = "TRUE",
  parameter ECP5_DDR3          = "TRUE",
  parameter NAND_SPI           = "TRUE",
  parameter BM_WIDTH           = 32
  ) ( 
  `ifdef hasSYSCLKO
    clk_125,
  `endif

  `ifndef hasDDR3B
    // DDR3 Instance 1 Pins
    DDR3A_data,
    DDR3A_dqs,
    DDR3A_clk,
    DDR3A_cke,
    DDR3A_ras_n,
    DDR3A_cas_n,
    DDR3A_we_n,
    DDR3A_cs_n,
    DDR3A_odt,
    DDR3A_dm,
    DDR3A_ba,
    DDR3A_addr,
    DDR3A_reset_n,
  `else
    // DDR3 Instance 2 Pins
    DDR3B_data,
    DDR3B_dqs,
    DDR3B_clk,
    DDR3B_cke,
    DDR3B_ras_n,
    DDR3B_cas_n,
    DDR3B_we_n,
    DDR3B_cs_n,
    DDR3B_odt,
    DDR3B_dm,
    DDR3B_ba,
    DDR3B_addr,
    DDR3B_reset_n,
  `endif

  `ifdef ddr3_mem_ctrl_SIM
    bm_clk,
    bm_req,
    bm_wrt,
    bm_addr,
    bm_wdata_valid,
    bm_wdata_eot,
    bm_wdata,
    bm_ack,
    bm_rdata_valid,
    bm_rdata_eot,
    bm_rdata,
  `endif

  // RGMII Ports
  
  DDR3_p_power_M18,
  DDR3_p_power_P18,
  DDR3_p_power_T18,
  DDR3_p_power_K3,
  DDR3_p_power_L1,
  DDR3_p_gnd_L5,
  DDR3_p_gnd_K17,
  DDR3_p_gnd_T16,


  // RGMIIA
  // Rx
  RGMIIA_RXD,
  RGMIIA_RX_DV,
  RGMIIA_RXC,
  // Tx
  RGMIIA_TXD,
  RGMIIA_TXEN,
  RGMIIA_TXC,

  // RGMIIB
  // Rx
  RGMIIB_RXD,
  RGMIIB_RX_DV,
  RGMIIB_RXC,
  // Tx
  RGMIIB_TXD,
  RGMIIB_TXEN,
  RGMIIB_TXC,

  // UART & SPI Ports
//  uart0_srx_pad_i,
//  uart0_stx_pad_o,
//
//
  spi0_mosi_o,
  spi0_ss_o,
  spi0_hold_n_o,
  spi0_w_n_o,
  spi0_miso_i,
  spi0_sck_o,
  
  spi1_sck_o,
  spi1_mosi_o,
  spi1_ss_o,
  spi1_hold_n_o,
  spi1_w_n_o,
  spi1_miso_i,

//  // JTAG Debug Pins
//  tdo_pad_o,
//  tms_pad_i,
//  tck_pad_i,
//  tdi_pad_i,

  // Dummy Ports
  dummy_i,
  dummy_o,
  DBG,
  
  //Clocks and Resets
  clk_pad_i,
  rst_n_pad_i
);

   input                     clk_pad_i;
   input                     rst_n_pad_i;

   `ifdef hasSYSCLKO
     output                    clk_125;
   `endif

   `ifndef hasDDR3B
     // DDR3 Instance 1
     inout   [`ddr3_mem_ctrl_DATA_WIDTH-1:0]  DDR3A_data;
     inout    [`ddr3_mem_ctrl_DQS_WIDTH-1:0]  DDR3A_dqs;
     output  [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]  DDR3A_clk;
     output   [`ddr3_mem_ctrl_CKE_WIDTH-1:0]  DDR3A_cke;
     output                                   DDR3A_ras_n;
     output                                   DDR3A_cas_n;
     output                                   DDR3A_we_n;
     output    [`ddr3_mem_ctrl_CS_WIDTH-1:0]  DDR3A_cs_n;
     output    [`ddr3_mem_ctrl_CS_WIDTH-1:0]  DDR3A_odt;
     output [`ddr3_mem_ctrl_DATA_WIDTH/8-1:0] DDR3A_dm;
     output  [`ddr3_mem_ctrl_BANK_WIDTH-1:0]  DDR3A_ba;
     output   [`ddr3_mem_ctrl_ROW_WIDTH-1:0]  DDR3A_addr;
     output                                   DDR3A_reset_n;
   `else
     // DDR3 Instance 2 
     inout   [`ddr3_mem_ctrl_DATA_WIDTH-1:0]  DDR3B_data;
     inout    [`ddr3_mem_ctrl_DQS_WIDTH-1:0]  DDR3B_dqs;
     output  [`ddr3_mem_ctrl_CLKO_WIDTH-1:0]  DDR3B_clk;
     output   [`ddr3_mem_ctrl_CKE_WIDTH-1:0]  DDR3B_cke;
     output                                   DDR3B_ras_n;
     output                                   DDR3B_cas_n;
     output                                   DDR3B_we_n;
     output    [`ddr3_mem_ctrl_CS_WIDTH-1:0]  DDR3B_cs_n;
     output    [`ddr3_mem_ctrl_CS_WIDTH-1:0]  DDR3B_odt;
     output [`ddr3_mem_ctrl_DATA_WIDTH/8-1:0] DDR3B_dm;
     output  [`ddr3_mem_ctrl_BANK_WIDTH-1:0]  DDR3B_ba;
     output   [`ddr3_mem_ctrl_ROW_WIDTH-1:0]  DDR3B_addr;
     output                                   DDR3B_reset_n;
   `endif

   `ifdef ddr3_mem_ctrl_SIM
   // Buffer Manager Interface
   input                                     bm_clk;
   input                                     bm_req;
   input                                     bm_wrt;
   input  [31:0]                             bm_addr;
   input                                     bm_wdata_valid;
   input                                     bm_wdata_eot;
   input  [(BM_WIDTH/8*9)-1:0]               bm_wdata;
   output                                    bm_ack;
   output                                    bm_rdata_valid;
   output                                    bm_rdata_eot;
   output  [BM_WIDTH-1:0]                    bm_rdata;
   `endif

   output  DDR3_p_power_M18;
   output  DDR3_p_power_P18;
   output  DDR3_p_power_T18;
   output  DDR3_p_power_K3;
   output  DDR3_p_power_L1;
   output  DDR3_p_gnd_L5;
   output  DDR3_p_gnd_K17;
   output  DDR3_p_gnd_T16;

   // RGMIIA
   // Rx
   input               [3:0] RGMIIA_RXD;
   input                     RGMIIA_RX_DV;
   input                     RGMIIA_RXC;
   // Tx
   output              [3:0] RGMIIA_TXD;
   output                    RGMIIA_TXEN;
   output                    RGMIIA_TXC;

   // RGMIIB
   // Rx_ddr3_i1
   input               [3:0] RGMIIB_RXD;
   input                     RGMIIB_RX_DV;
   input                     RGMIIB_RXC;
   // Tx
   output              [3:0] RGMIIB_TXD;
   output                    RGMIIB_TXEN;
   output                    RGMIIB_TXC;
  
   // UART & SPI Ports
//   input                     uart0_srx_pad_i;
//   output                    uart0_stx_pad_o;
//  
//

   output                    spi0_sck_o;
   output                    spi0_mosi_o;
   output                    spi0_ss_o;
   output                    spi0_hold_n_o;
   output                    spi0_w_n_o;
   input                     spi0_miso_i;
   output                    spi1_sck_o;
   output                    spi1_mosi_o;
   output                    spi1_ss_o;
   output                    spi1_hold_n_o;
   output                    spi1_w_n_o;
   input                     spi1_miso_i;

//   // JTAG Debug Ports
//   output                    tdo_pad_o;
//   input                     tms_pad_i;
//   input                     tck_pad_i;
//   input                     tdi_pad_i;

   // Dummy Ports for Buffer Manager Logic (to prevent optimisation)
   input  [4:0]              dummy_i /* synthesis syn_useioff=0 */;
   output [3:0]              dummy_o /* synthesis syn_useioff=0 */;

   /////////////////////
   //
   // Triax Signals
   //
   /////////////////////

   inout [11:0]            DBG;
   assign DDR3_p_power_M18 = 1'b1;
   assign DDR3_p_power_P18 = 1'b1;
   assign DDR3_p_power_T18 = 1'b1;
   assign DDR3_p_power_K3  = 1'b1;
   assign DDR3_p_power_L1  = 1'b1;
   assign DDR3_p_gnd_L5    = 1'b0;
   assign DDR3_p_gnd_K17   = 1'b0;
   assign DDR3_p_gnd_T16   = 1'b0;

   wire  [11:0]              DBG_O;

   wire                      bm_req;
   wire                      bm_wrt;
   wire  [31:0]              bm_addr;
   wire                      bm_wdata_valid;
   wire                      bm_wdata_eot;
   wire  [(BM_WIDTH/8*9)-1:0]bm_wdata;
   wire                      bm_ack;
   wire                      bm_rdata_valid;
   wire                      bm_rdata_eot;
   wire [BM_WIDTH-1:0]       bm_rdata;

   wire                      clk_125;

   wire [31:0]               wbs_d_ddr3B_dat_i /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_ack_i /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_err_i /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_rty_i /* synthesis syn_keep=1 */;
   wire [31:0]               wbs_d_ddr3B_adr_o /* synthesis syn_keep=1 */;
   wire [31:0]               wbs_d_ddr3B_dat_o /* synthesis syn_keep=1 */;
   wire [3:0]                wbs_d_ddr3B_sel_o /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_we_o  /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_cyc_o /* synthesis syn_keep=1 */;
   wire                      wbs_d_ddr3B_stb_o /* synthesis syn_keep=1 */;
   wire [2:0]                wbs_d_ddr3B_cti_o /* synthesis syn_keep=1 */;
   wire [1:0]                wbs_d_ddr3B_bte_o /* synthesis syn_keep=1 */;

   wire [31:0]               wbs_d_hostif_dat_i /* synthesis syn_keep=1 */;
   wire                      wbs_d_hostif_ack_i /* synthesis syn_keep=1 */;
   wire                      wbs_d_hostif_err_i /* synthesis syn_keep=1 */;
   wire [7:0]                hostif_irq_i       /* synthesis syn_keep=1 */;
   wire [31:0]               wbs_d_hostif_adr_o /* synthesis syn_keep=1 */;
   wire [31:0]               wbs_d_hostif_dat_o /* synthesis syn_keep=1 */;
   wire [3:0]                wbs_d_hostif_sel_o /* synthesis syn_keep=1 */;
   wire                      wbs_d_hostif_we_o  /* synthesis syn_keep=1 */;
   wire                      wbs_d_hostif_cyc_o /* synthesis syn_keep=1 */;
   wire                      wbs_d_hostif_stb_o /* synthesis syn_keep=1 */;
   wire [2:0]                wbs_d_hostif_cti_o /* synthesis syn_keep=1 */;
   wire [1:0]                wbs_d_hostif_bte_o /* synthesis syn_keep=1 */;
   wire                      wb_rst_o           /* synthesis syn_keep=1 */;
   wire                      DDR3PLL_wb_clk_o   /* synthesis syn_keep=1 */;
   wire                      clk_osc            /* synthesis syn_keep=1 */;
   wire                      GND                /* synthesis syn_keep=1 */;

   wire                      ddr3_clk_good      /* synthesis syn_keep=1 */;

   wire                      uart0_srx_pad_i;
   wire                      uart0_stx_pad_o;

   /////////////////////
   //
   // Dummy Logic
   //
   /////////////////////

   `ifndef ddr3_mem_ctrl_SIM
   assign bm_req         = dummy_i[0];
   assign bm_wrt         = dummy_i[1];
   assign bm_addr        = {32{dummy_i[2]}};
   assign bm_wdata_valid = dummy_i[3];
   assign bm_wdata_eot   = dummy_i[4];
   assign bm_wdata       = {BM_WIDTH/8*9{dummy_i[0]}};
   assign dummy_o[0]     = bm_ack;
   assign dummy_o[1]     = bm_rdata_valid | bm_rdata_eot | bm_rdata;
   `endif

   assign dummy_o[3]     = wbs_d_ddr3B_adr_o ||
                           wbs_d_ddr3B_dat_o ||
                           wbs_d_ddr3B_sel_o ||
                           wbs_d_ddr3B_we_o  ||
                           wbs_d_ddr3B_cyc_o ||
                           wbs_d_ddr3B_stb_o ||
                           wbs_d_ddr3B_cti_o ||
                           wbs_d_ddr3B_bte_o;

   assign wbs_d_ddr3B_dat_i  = 32'b0;
   assign wbs_d_ddr3B_ack_i  = 1'b0;
   assign wbs_d_ddr3B_err_i  = 1'b0;
   assign wbs_d_ddr3B_rty_i  = 1'b0;

   /////////////////////
   //
   // Instances
   //
   /////////////////////
   
   hostif i_hostif (
     .wb_clk                 (DDR3PLL_wb_clk_o),
     .wb_rst                 (wb_rst_o),
     .wbs_d_hostif_cyc       (wbs_d_hostif_cyc_o),
     .wbs_d_hostif_stb       (wbs_d_hostif_stb_o),
     .wbs_d_hostif_cti       (wbs_d_hostif_cti_o),
     .wbs_d_hostif_bte       (wbs_d_hostif_bte_o),
     .wbs_d_hostif_sel       (wbs_d_hostif_sel_o),
     .wbs_d_hostif_we        (wbs_d_hostif_we_o),
     .wbs_d_hostif_adr       (wbs_d_hostif_adr_o),
     .wbs_d_hostif_dat_i     (wbs_d_hostif_dat_o),
     .wbs_d_hostif_dat_o     (wbs_d_hostif_dat_i),
     .wbs_d_hostif_ack       (wbs_d_hostif_ack_i),
     .wbs_d_hostif_err       (wbs_d_hostif_err_i),
     .hostif_irq             (hostif_irq_i)
   );

   assign                    GND               = 1'b0;
   
   //////////////////// 
   //
   // ORSOC Processor
   //
   ////////////////////
   
   orpsoc_top # (
     .rom0_aw                 (10),
     .JTAG_DEBUG              (JTAG_DEBUG),
     .ECP5_DDR3               (ECP5_DDR3),
     .NAND_SPI                (NAND_SPI),
     .BM_WIDTH                (BM_WIDTH)
   )
   i_orpsoc_top (
     // UART
     .uart0_srx_pad_i         (uart0_srx_pad_i),
     .uart0_stx_pad_o         (uart0_stx_pad_o), 

     // FPGA Boot SPI Pins
     .spi0_sck_o              (spi0_sck_o),
     .spi0_mosi_o             (spi0_mosi_o),
     .spi0_miso_i             (spi0_miso_i),
     .spi0_hold_n_o           (spi0_hold_n_o),
     .spi0_w_n_o              (spi0_w_n_o),
     .spi0_ss_o               (spi0_ss_o),

     // SPI Nand Ports
     .spi1_sck_o              (spi1_sck_o),
     .spi1_mosi_o             (spi1_mosi_o),
     .spi1_ss_o               (spi1_ss_o),
     .spi1_hold_n_o           (spi1_hold_n_o),
     .spi1_w_n_o              (spi1_w_n_o),
     .spi1_miso_i             (spi1_miso_i),

     // JTAG Debug Pins
     .tdo_pad_o               (tdo_pad_o),
     .tms_pad_i               (tms_pad_i),
     .tck_pad_i               (tck_pad_i),
     .tdi_pad_i               (tdi_pad_i),

     // DDR3 Pins
     `ifndef hasDDR3B
     .ddr3_memem_ddr_data     (DDR3A_data),
     .ddr3_memem_ddr_dqs      (DDR3A_dqs),
     .ddr3_memem_ddr_clk      (DDR3A_clk),
     .ddr3_memem_ddr_cke      (DDR3A_cke),
     .ddr3_memem_ddr_ras_n    (DDR3A_ras_n),
     .ddr3_memem_ddr_cas_n    (DDR3A_cas_n),
     .ddr3_memem_ddr_we_n     (DDR3A_we_n),
     .ddr3_memem_ddr_cs_n     (DDR3A_cs_n),
     .ddr3_memem_ddr_odt      (DDR3A_odt),
     .ddr3_memem_ddr_dm       (DDR3A_dm),
     .ddr3_memem_ddr_ba       (DDR3A_ba),
     .ddr3_memem_ddr_addr     (DDR3A_addr),
     .ddr3_memem_ddr_reset_n  (DDR3A_reset_n),
     `else
     .ddr3_memem_ddr_data     (DDR3B_data),
     .ddr3_memem_ddr_dqs      (DDR3B_dqs),
     .ddr3_memem_ddr_clk      (DDR3B_clk),
     .ddr3_memem_ddr_cke      (DDR3B_cke),
     .ddr3_memem_ddr_ras_n    (DDR3B_ras_n),
     .ddr3_memem_ddr_cas_n    (DDR3B_cas_n),
     .ddr3_memem_ddr_we_n     (DDR3B_we_n),
     .ddr3_memem_ddr_cs_n     (DDR3B_cs_n),
     .ddr3_memem_ddr_odt      (DDR3B_odt),
     .ddr3_memem_ddr_dm       (DDR3B_dm),
     .ddr3_memem_ddr_ba       (DDR3B_ba),
     .ddr3_memem_ddr_addr     (DDR3B_addr),
     .ddr3_memem_ddr_reset_n  (DDR3B_reset_n),
     `endif
 
     // DDR3B Pins
     .wbs_d_ddr3B_adr_o       (wbs_d_ddr3B_adr_o),
     .wbs_d_ddr3B_dat_o       (wbs_d_ddr3B_dat_o),
     .wbs_d_ddr3B_sel_o       (wbs_d_ddr3B_sel_o),
     .wbs_d_ddr3B_we_o        (wbs_d_ddr3B_we_o),
     .wbs_d_ddr3B_cyc_o       (wbs_d_ddr3B_cyc_o),
     .wbs_d_ddr3B_stb_o       (wbs_d_ddr3B_stb_o),
     .wbs_d_ddr3B_cti_o       (wbs_d_ddr3B_cti_o),
     .wbs_d_ddr3B_bte_o       (wbs_d_ddr3B_bte_o),
     .wbs_d_ddr3B_dat_i       (wbs_d_ddr3B_dat_i),
     .wbs_d_ddr3B_ack_i       (wbs_d_ddr3B_ack_i),
     .wbs_d_ddr3B_err_i       (wbs_d_ddr3B_err_i),
     .wbs_d_ddr3B_rty_i       (wbs_d_ddr3B_rty_i),

     // Triax Host IF Pins
     .wbs_d_hostif_adr_o      (wbs_d_hostif_adr_o),
     .wbs_d_hostif_dat_o      (wbs_d_hostif_dat_o),
     .wbs_d_hostif_sel_o      (wbs_d_hostif_sel_o),
     .wbs_d_hostif_we_o       (wbs_d_hostif_we_o),
     .wbs_d_hostif_cyc_o      (wbs_d_hostif_cyc_o),
     .wbs_d_hostif_stb_o      (wbs_d_hostif_stb_o),
     .wbs_d_hostif_cti_o      (wbs_d_hostif_cti_o),
     .wbs_d_hostif_bte_o      (wbs_d_hostif_bte_o),
     .wbs_d_hostif_dat_i      (wbs_d_hostif_dat_i),
     .wbs_d_hostif_ack_i      (wbs_d_hostif_ack_i),
     .wbs_d_hostif_err_i      (wbs_d_hostif_err_i),
     .hostif_irq_i            (hostif_irq_i),
     .wb_rst_o                (wb_rst_o),
     .DDR3PLL_wb_clk_o        (DDR3PLL_wb_clk_o),

     // Buffer Manager Pins
     .bm_clk                  (clk_125),
     .bm_req                  (bm_req),
     .bm_wrt                  (bm_wrt),
     .bm_addr                 (bm_addr),
     .bm_wdata_valid          (bm_wdata_valid),
     .bm_wdata_eot            (bm_wdata_eot),
     .bm_wdata                (bm_wdata),
     .bm_ack                  (bm_ack),
     .bm_rdata_valid          (bm_rdata_valid),
     .bm_rdata_eot            (bm_rdata_eot),
     .bm_rdata                (bm_rdata),
 
     // Clocks and Resets
     .ddr3_clk_good_o         (ddr3_clk_good),
     .clk_125_o               (clk_125),
     .clk_osc                 (clk_osc),
     `ifdef ext_or1k_rst
        .ext_or1k_rst_i       (wb_rst_o),          // generated by hostIf
     `endif//     .wb_rst_o                (open)
     .clk_pad_i               (clk_pad_i),
     .rst_n_pad_i             (rst_n_pad_i)
   );

   `ifndef SIM
   //////////////////// 
   //
   // RGMII Instances
   //
   ///////////////////

   rgmii i_RGMIIA (
     .clk_sync               (clk_125),
     .rst_n                  (rst_n_pad_i),
     .rx_data                (RGMIIA_RXD),
     .rx_dv                  (RGMIIA_RX_DV),
     .rx_clk                 (RGMIIA_RXC),
     .tx_data                (RGMIIA_TXD),
     .tx_en                  (RGMIIA_TXEN),
     .tx_clk                 (RGMIIA_TXC)
   );
   
   rgmii i_RGMIIB (
     .clk_sync               (clk_125),
     .rst_n                  (rst_n_pad_i),
     .rx_data                (RGMIIB_RXD),
     .rx_dv                  (RGMIIB_RX_DV),
     .rx_clk                 (RGMIIB_RXC),
     .tx_data                (RGMIIB_TXD),
     .tx_en                  (RGMIIB_TX_EN),
     .tx_clk                 (RGMIIB_TXC)
   );
   `endif
   
   /////////////////////
   //
   // Debug
   //
   /////////////////////

  `ifdef hasMxLonDBG  // define at top of file
    OB DBG_OB_u0  (.I(DBG_O[0]),      .O(DBG[0]));
    OB DBG_OB_u1  (.I(DBG_O[1]),      .O(DBG[1]));
    OB DBG_OB_u2  (.I(DBG_O[2]),      .O(DBG[2]));
    OB DBG_OB_u3  (.I(DBG_O[3]),      .O(DBG[3]));  
    OB DBG_OB_u4  (.I(DBG_O[4]),      .O(DBG[4]));
    OB DBG_OB_u5  (.I(DBG_O[5]),      .O(DBG[5]));
    OB DBG_OB_u6  (.I(DBG_O[6]),      .O(DBG[6]));
    OB DBG_OB_u7  (.I(DBG_O[7]),      .O(DBG[7]));
    OB DBG_OB_u8  (.I(DBG_O[8]),      .O(DBG[8]));
    OB DBG_OB_u9  (.I(DBG_O[9]),      .O(DBG[9]));
    OB DBG_OB_u10 (.I(DBG_O[10]),      .O(DBG[10]));
    OB DBG_OB_u11 (.I(DBG_O[11]),     .O(DBG[11]));
  `else
    `ifdef hasSPIonDBG
      OB DBG_OB_u0  (.I(DBG_O[0]),          .O(DBG[0]));
      OB DBG_OB_u1  (.I(DBG_O[1]),          .O(DBG[1]));
      OB DBG_OB_u2  (.I(DBG_O[2]),          .O(DBG[2]));
      OB DBG_OB_u3  (.I(DBG_O[3]),          .O(DBG[3]));  
      OB DBG_OB_u4  (.I(spi0_ss_o),          .O(DBG[4]));
      OB DBG_OB_u5  (.I(spi0_sck_o),        .O(DBG[5]));
      OB DBG_OB_u6  (.I(spi0_miso_i),        .O(DBG[6]));
      OB DBG_OB_u7  (.I(spi0_mosi_o),        .O(DBG[7]));
      OB DBG_OB_u8  (.I(DBG_O[8]),      .O(DBG[8]));
    `else
      OB DBG_OB_u0  (.I(DBG_O[0]),      .O(DBG[0]));
      IB DBG_OB_u1  (.O(tck_pad_i),      .I(DBG[1]));
      IB DBG_OB_u2  (.O(tdi_pad_i),      .I(DBG[2]));
      OB DBG_OB_u3  (.I(DBG_O[3]),      .O(DBG[3]));  
      OB DBG_OB_u4  (.I(DBG_O[4]),      .O(DBG[4]));
      OB DBG_OB_u5  (.I(DBG_O[5]),      .O(DBG[5]));
      OB DBG_OB_u6  (.I(DBG_O[6]),      .O(DBG[6]));
//      OB DBG_OB_u6  (.I(uart0_stx_pad_o),.O(DBG[6]));
      IB DBG_OB_u7  (.O(tms_pad_i),      .I(DBG[7]));
//      IB DBG_OB_u7  (.O(uart0_srx_pad_i),.I(DBG[7]));

      OB DBG_OB_u8  (.I(tdo_pad_o),      .O(DBG[8]));
    `endif

    `ifdef hasSYSCLKO
      OB DBG_OB_u9  (.I(clk_125),        .O(DBG[9]));
    `else
      OB DBG_OB_u9  (.I(DBG_O[9]),        .O(DBG[9]));
    `endif

    `ifdef hasUARTonDBG
      `ifdef hasUART_RX
        IB DBG_OB_u10 (.O(uart0_srx_pad_i),  .I(DBG[10]));
      `else
        OB DBG_OB_u10 (.I(DBG_O[10]),      .O(DBG[10]));
      `endif
      OB DBG_OB_u11 (.I(uart0_stx_pad_o),    .O(DBG[11]));
    `else
      OB DBG_OB_u10 (.I(DBG_O[10]),       .O(DBG[10]));
      OB DBG_OB_u11 (.I(DBG_O[11]),       .O(DBG[11]));
    `endif
  `endif
   /*
   assign DBG[0] = 0;//;                     //R3
   assign DBG[3] = 0;//;                     //A13
   assign DBG[4] = 0;//;                     //B13
   assign DBG[5] = 0;//;                     //C13
   assign DBG[6] = 0;//;                     //D13
   assign DBG[9] = 0;//;                     //C14

   // JTAG Debug  Pins are Connected to DBG[9:6] but have their own ports at the
   // top level of this module
   // assign DBG[1] = tck_pad_i;             //E12
   // assign DBG[2] = tdi_pad_i;             //A12
   // assign DBG[7] = tms_pad_i;             //E13
   // assign DBG[8] = tdo_pad_o;             //A14

   // UART Pins are Connected to DBG[11:10] but have their own ports at the
   // top level of this module
   // assign DBG[10] = uart0_srx_pad_i;      //D14
   // assign DBG[11] = uart0_stx_pad_o;      //E14
   */

endmodule
