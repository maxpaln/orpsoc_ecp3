wire [31:0] wb_m2s_or1k_i_adr;
wire [31:0] wb_m2s_or1k_i_dat;
wire  [3:0] wb_m2s_or1k_i_sel;
wire        wb_m2s_or1k_i_we;
wire        wb_m2s_or1k_i_cyc;
wire        wb_m2s_or1k_i_stb;
wire  [2:0] wb_m2s_or1k_i_cti;
wire  [1:0] wb_m2s_or1k_i_bte;
wire [31:0] wb_s2m_or1k_i_dat;
wire        wb_s2m_or1k_i_ack;
wire        wb_s2m_or1k_i_err;
wire        wb_s2m_or1k_i_rty;
wire [31:0] wb_m2s_or1k_d_adr;
wire [31:0] wb_m2s_or1k_d_dat;
wire  [3:0] wb_m2s_or1k_d_sel;
wire        wb_m2s_or1k_d_we;
wire        wb_m2s_or1k_d_cyc;
wire        wb_m2s_or1k_d_stb;
wire  [2:0] wb_m2s_or1k_d_cti;
wire  [1:0] wb_m2s_or1k_d_bte;
wire [31:0] wb_s2m_or1k_d_dat;
wire        wb_s2m_or1k_d_ack;
wire        wb_s2m_or1k_d_err;
wire        wb_s2m_or1k_d_rty;
wire [31:0] wb_m2s_dbg_adr;
wire [31:0] wb_m2s_dbg_dat;
wire  [3:0] wb_m2s_dbg_sel;
wire        wb_m2s_dbg_we;
wire        wb_m2s_dbg_cyc;
wire        wb_m2s_dbg_stb;
wire  [2:0] wb_m2s_dbg_cti;
wire  [1:0] wb_m2s_dbg_bte;
wire [31:0] wb_s2m_dbg_dat;
wire        wb_s2m_dbg_ack;
wire        wb_s2m_dbg_err;
wire        wb_s2m_dbg_rty;
wire [31:0] wb_m2s_ddr3B_adr;
wire [31:0] wb_m2s_ddr3B_dat;
wire  [3:0] wb_m2s_ddr3B_sel;
wire        wb_m2s_ddr3B_we;
wire        wb_m2s_ddr3B_cyc;
wire        wb_m2s_ddr3B_stb;
wire  [2:0] wb_m2s_ddr3B_cti;
wire  [1:0] wb_m2s_ddr3B_bte;
wire [31:0] wb_s2m_ddr3B_dat;
wire        wb_s2m_ddr3B_ack;
wire        wb_s2m_ddr3B_err;
wire        wb_s2m_ddr3B_rty;
wire [31:0] wb_m2s_spi0_adr;
wire  [7:0] wb_m2s_spi0_dat;
wire  [3:0] wb_m2s_spi0_sel;
wire        wb_m2s_spi0_we;
wire        wb_m2s_spi0_cyc;
wire        wb_m2s_spi0_stb;
wire  [2:0] wb_m2s_spi0_cti;
wire  [1:0] wb_m2s_spi0_bte;
wire  [7:0] wb_s2m_spi0_dat;
wire        wb_s2m_spi0_ack;
wire        wb_s2m_spi0_err;
wire        wb_s2m_spi0_rty;
wire [31:0] wb_m2s_ddr3A_adr;
wire [31:0] wb_m2s_ddr3A_dat;
wire  [3:0] wb_m2s_ddr3A_sel;
wire        wb_m2s_ddr3A_we;
wire        wb_m2s_ddr3A_cyc;
wire        wb_m2s_ddr3A_stb;
wire  [2:0] wb_m2s_ddr3A_cti;
wire  [1:0] wb_m2s_ddr3A_bte;
wire [31:0] wb_s2m_ddr3A_dat;
wire        wb_s2m_ddr3A_ack;
wire        wb_s2m_ddr3A_err;
wire        wb_s2m_ddr3A_rty;
wire [31:0] wb_m2s_rom0_adr;
wire [31:0] wb_m2s_rom0_dat;
wire  [3:0] wb_m2s_rom0_sel;
wire        wb_m2s_rom0_we;
wire        wb_m2s_rom0_cyc;
wire        wb_m2s_rom0_stb;
wire  [2:0] wb_m2s_rom0_cti;
wire  [1:0] wb_m2s_rom0_bte;
wire [31:0] wb_s2m_rom0_dat;
wire        wb_s2m_rom0_ack;
wire        wb_s2m_rom0_err;
wire        wb_s2m_rom0_rty;
wire [31:0] wb_m2s_hostif0_adr;
wire [31:0] wb_m2s_hostif0_dat;
wire  [3:0] wb_m2s_hostif0_sel;
wire        wb_m2s_hostif0_we;
wire        wb_m2s_hostif0_cyc;
wire        wb_m2s_hostif0_stb;
wire  [2:0] wb_m2s_hostif0_cti;
wire  [1:0] wb_m2s_hostif0_bte;
wire [31:0] wb_s2m_hostif0_dat;
wire        wb_s2m_hostif0_ack;
wire        wb_s2m_hostif0_err;
wire        wb_s2m_hostif0_rty;
wire [31:0] wb_m2s_uart0_adr;
wire  [7:0] wb_m2s_uart0_dat;
wire  [3:0] wb_m2s_uart0_sel;
wire        wb_m2s_uart0_we;
wire        wb_m2s_uart0_cyc;
wire        wb_m2s_uart0_stb;
wire  [2:0] wb_m2s_uart0_cti;
wire  [1:0] wb_m2s_uart0_bte;
wire  [7:0] wb_s2m_uart0_dat;
wire        wb_s2m_uart0_ack;
wire        wb_s2m_uart0_err;
wire        wb_s2m_uart0_rty;
wire [31:0] wb_m2s_spi1_adr;
wire  [7:0] wb_m2s_spi1_dat;
wire  [3:0] wb_m2s_spi1_sel;
wire        wb_m2s_spi1_we;
wire        wb_m2s_spi1_cyc;
wire        wb_m2s_spi1_stb;
wire  [2:0] wb_m2s_spi1_cti;
wire  [1:0] wb_m2s_spi1_bte;
wire  [7:0] wb_s2m_spi1_dat;
wire        wb_s2m_spi1_ack;
wire        wb_s2m_spi1_err;
wire        wb_s2m_spi1_rty;

wb_intercon wb_intercon0
   (.wb_clk_i         (wb_clk),
    .wb_rst_i         (wb_rst),
    .wb_or1k_i_adr_i  (wb_m2s_or1k_i_adr),
    .wb_or1k_i_dat_i  (wb_m2s_or1k_i_dat),
    .wb_or1k_i_sel_i  (wb_m2s_or1k_i_sel),
    .wb_or1k_i_we_i   (wb_m2s_or1k_i_we),
    .wb_or1k_i_cyc_i  (wb_m2s_or1k_i_cyc),
    .wb_or1k_i_stb_i  (wb_m2s_or1k_i_stb),
    .wb_or1k_i_cti_i  (wb_m2s_or1k_i_cti),
    .wb_or1k_i_bte_i  (wb_m2s_or1k_i_bte),
    .wb_or1k_i_dat_o  (wb_s2m_or1k_i_dat),
    .wb_or1k_i_ack_o  (wb_s2m_or1k_i_ack),
    .wb_or1k_i_err_o  (wb_s2m_or1k_i_err),
    .wb_or1k_i_rty_o  (wb_s2m_or1k_i_rty),
    .wb_or1k_d_adr_i  (wb_m2s_or1k_d_adr),
    .wb_or1k_d_dat_i  (wb_m2s_or1k_d_dat),
    .wb_or1k_d_sel_i  (wb_m2s_or1k_d_sel),
    .wb_or1k_d_we_i   (wb_m2s_or1k_d_we),
    .wb_or1k_d_cyc_i  (wb_m2s_or1k_d_cyc),
    .wb_or1k_d_stb_i  (wb_m2s_or1k_d_stb),
    .wb_or1k_d_cti_i  (wb_m2s_or1k_d_cti),
    .wb_or1k_d_bte_i  (wb_m2s_or1k_d_bte),
    .wb_or1k_d_dat_o  (wb_s2m_or1k_d_dat),
    .wb_or1k_d_ack_o  (wb_s2m_or1k_d_ack),
    .wb_or1k_d_err_o  (wb_s2m_or1k_d_err),
    .wb_or1k_d_rty_o  (wb_s2m_or1k_d_rty),
    .wb_dbg_adr_i     (wb_m2s_dbg_adr),
    .wb_dbg_dat_i     (wb_m2s_dbg_dat),
    .wb_dbg_sel_i     (wb_m2s_dbg_sel),
    .wb_dbg_we_i      (wb_m2s_dbg_we),
    .wb_dbg_cyc_i     (wb_m2s_dbg_cyc),
    .wb_dbg_stb_i     (wb_m2s_dbg_stb),
    .wb_dbg_cti_i     (wb_m2s_dbg_cti),
    .wb_dbg_bte_i     (wb_m2s_dbg_bte),
    .wb_dbg_dat_o     (wb_s2m_dbg_dat),
    .wb_dbg_ack_o     (wb_s2m_dbg_ack),
    .wb_dbg_err_o     (wb_s2m_dbg_err),
    .wb_dbg_rty_o     (wb_s2m_dbg_rty),
    .wb_ddr3B_adr_o   (wb_m2s_ddr3B_adr),
    .wb_ddr3B_dat_o   (wb_m2s_ddr3B_dat),
    .wb_ddr3B_sel_o   (wb_m2s_ddr3B_sel),
    .wb_ddr3B_we_o    (wb_m2s_ddr3B_we),
    .wb_ddr3B_cyc_o   (wb_m2s_ddr3B_cyc),
    .wb_ddr3B_stb_o   (wb_m2s_ddr3B_stb),
    .wb_ddr3B_cti_o   (wb_m2s_ddr3B_cti),
    .wb_ddr3B_bte_o   (wb_m2s_ddr3B_bte),
    .wb_ddr3B_dat_i   (wb_s2m_ddr3B_dat),
    .wb_ddr3B_ack_i   (wb_s2m_ddr3B_ack),
    .wb_ddr3B_err_i   (wb_s2m_ddr3B_err),
    .wb_ddr3B_rty_i   (wb_s2m_ddr3B_rty),
    .wb_spi0_adr_o    (wb_m2s_spi0_adr),
    .wb_spi0_dat_o    (wb_m2s_spi0_dat),
    .wb_spi0_sel_o    (wb_m2s_spi0_sel),
    .wb_spi0_we_o     (wb_m2s_spi0_we),
    .wb_spi0_cyc_o    (wb_m2s_spi0_cyc),
    .wb_spi0_stb_o    (wb_m2s_spi0_stb),
    .wb_spi0_cti_o    (wb_m2s_spi0_cti),
    .wb_spi0_bte_o    (wb_m2s_spi0_bte),
    .wb_spi0_dat_i    (wb_s2m_spi0_dat),
    .wb_spi0_ack_i    (wb_s2m_spi0_ack),
    .wb_spi0_err_i    (wb_s2m_spi0_err),
    .wb_spi0_rty_i    (wb_s2m_spi0_rty),
    .wb_ddr3A_adr_o   (wb_m2s_ddr3A_adr),
    .wb_ddr3A_dat_o   (wb_m2s_ddr3A_dat),
    .wb_ddr3A_sel_o   (wb_m2s_ddr3A_sel),
    .wb_ddr3A_we_o    (wb_m2s_ddr3A_we),
    .wb_ddr3A_cyc_o   (wb_m2s_ddr3A_cyc),
    .wb_ddr3A_stb_o   (wb_m2s_ddr3A_stb),
    .wb_ddr3A_cti_o   (wb_m2s_ddr3A_cti),
    .wb_ddr3A_bte_o   (wb_m2s_ddr3A_bte),
    .wb_ddr3A_dat_i   (wb_s2m_ddr3A_dat),
    .wb_ddr3A_ack_i   (wb_s2m_ddr3A_ack),
    .wb_ddr3A_err_i   (wb_s2m_ddr3A_err),
    .wb_ddr3A_rty_i   (wb_s2m_ddr3A_rty),
    .wb_rom0_adr_o    (wb_m2s_rom0_adr),
    .wb_rom0_dat_o    (wb_m2s_rom0_dat),
    .wb_rom0_sel_o    (wb_m2s_rom0_sel),
    .wb_rom0_we_o     (wb_m2s_rom0_we),
    .wb_rom0_cyc_o    (wb_m2s_rom0_cyc),
    .wb_rom0_stb_o    (wb_m2s_rom0_stb),
    .wb_rom0_cti_o    (wb_m2s_rom0_cti),
    .wb_rom0_bte_o    (wb_m2s_rom0_bte),
    .wb_rom0_dat_i    (wb_s2m_rom0_dat),
    .wb_rom0_ack_i    (wb_s2m_rom0_ack),
    .wb_rom0_err_i    (wb_s2m_rom0_err),
    .wb_rom0_rty_i    (wb_s2m_rom0_rty),
    .wb_hostif0_adr_o (wb_m2s_hostif0_adr),
    .wb_hostif0_dat_o (wb_m2s_hostif0_dat),
    .wb_hostif0_sel_o (wb_m2s_hostif0_sel),
    .wb_hostif0_we_o  (wb_m2s_hostif0_we),
    .wb_hostif0_cyc_o (wb_m2s_hostif0_cyc),
    .wb_hostif0_stb_o (wb_m2s_hostif0_stb),
    .wb_hostif0_cti_o (wb_m2s_hostif0_cti),
    .wb_hostif0_bte_o (wb_m2s_hostif0_bte),
    .wb_hostif0_dat_i (wb_s2m_hostif0_dat),
    .wb_hostif0_ack_i (wb_s2m_hostif0_ack),
    .wb_hostif0_err_i (wb_s2m_hostif0_err),
    .wb_hostif0_rty_i (wb_s2m_hostif0_rty),
    .wb_uart0_adr_o   (wb_m2s_uart0_adr),
    .wb_uart0_dat_o   (wb_m2s_uart0_dat),
    .wb_uart0_sel_o   (wb_m2s_uart0_sel),
    .wb_uart0_we_o    (wb_m2s_uart0_we),
    .wb_uart0_cyc_o   (wb_m2s_uart0_cyc),
    .wb_uart0_stb_o   (wb_m2s_uart0_stb),
    .wb_uart0_cti_o   (wb_m2s_uart0_cti),
    .wb_uart0_bte_o   (wb_m2s_uart0_bte),
    .wb_uart0_dat_i   (wb_s2m_uart0_dat),
    .wb_uart0_ack_i   (wb_s2m_uart0_ack),
    .wb_uart0_err_i   (wb_s2m_uart0_err),
    .wb_uart0_rty_i   (wb_s2m_uart0_rty),
    .wb_spi1_adr_o    (wb_m2s_spi1_adr),
    .wb_spi1_dat_o    (wb_m2s_spi1_dat),
    .wb_spi1_sel_o    (wb_m2s_spi1_sel),
    .wb_spi1_we_o     (wb_m2s_spi1_we),
    .wb_spi1_cyc_o    (wb_m2s_spi1_cyc),
    .wb_spi1_stb_o    (wb_m2s_spi1_stb),
    .wb_spi1_cti_o    (wb_m2s_spi1_cti),
    .wb_spi1_bte_o    (wb_m2s_spi1_bte),
    .wb_spi1_dat_i    (wb_s2m_spi1_dat),
    .wb_spi1_ack_i    (wb_s2m_spi1_ack),
    .wb_spi1_err_i    (wb_s2m_spi1_err),
    .wb_spi1_rty_i    (wb_s2m_spi1_rty));

