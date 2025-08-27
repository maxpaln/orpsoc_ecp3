module wb_intercon
   (input         wb_clk_i,
    input         wb_rst_i,
    input  [31:0] wb_or1k_i_adr_i,
    input  [31:0] wb_or1k_i_dat_i,
    input   [3:0] wb_or1k_i_sel_i,
    input         wb_or1k_i_we_i,
    input         wb_or1k_i_cyc_i,
    input         wb_or1k_i_stb_i,
    input   [2:0] wb_or1k_i_cti_i,
    input   [1:0] wb_or1k_i_bte_i,
    output [31:0] wb_or1k_i_dat_o,
    output        wb_or1k_i_ack_o,
    output        wb_or1k_i_err_o,
    output        wb_or1k_i_rty_o,
    input  [31:0] wb_or1k_d_adr_i,
    input  [31:0] wb_or1k_d_dat_i,
    input   [3:0] wb_or1k_d_sel_i,
    input         wb_or1k_d_we_i,
    input         wb_or1k_d_cyc_i,
    input         wb_or1k_d_stb_i,
    input   [2:0] wb_or1k_d_cti_i,
    input   [1:0] wb_or1k_d_bte_i,
    output [31:0] wb_or1k_d_dat_o,
    output        wb_or1k_d_ack_o,
    output        wb_or1k_d_err_o,
    output        wb_or1k_d_rty_o,
    input  [31:0] wb_dbg_adr_i,
    input  [31:0] wb_dbg_dat_i,
    input   [3:0] wb_dbg_sel_i,
    input         wb_dbg_we_i,
    input         wb_dbg_cyc_i,
    input         wb_dbg_stb_i,
    input   [2:0] wb_dbg_cti_i,
    input   [1:0] wb_dbg_bte_i,
    output [31:0] wb_dbg_dat_o,
    output        wb_dbg_ack_o,
    output        wb_dbg_err_o,
    output        wb_dbg_rty_o,
    output [31:0] wb_ddr3B_adr_o,
    output [31:0] wb_ddr3B_dat_o,
    output  [3:0] wb_ddr3B_sel_o,
    output        wb_ddr3B_we_o,
    output        wb_ddr3B_cyc_o,
    output        wb_ddr3B_stb_o,
    output  [2:0] wb_ddr3B_cti_o,
    output  [1:0] wb_ddr3B_bte_o,
    input  [31:0] wb_ddr3B_dat_i,
    input         wb_ddr3B_ack_i,
    input         wb_ddr3B_err_i,
    input         wb_ddr3B_rty_i,
    output [31:0] wb_spi0_adr_o,
    output  [7:0] wb_spi0_dat_o,
    output  [3:0] wb_spi0_sel_o,
    output        wb_spi0_we_o,
    output        wb_spi0_cyc_o,
    output        wb_spi0_stb_o,
    output  [2:0] wb_spi0_cti_o,
    output  [1:0] wb_spi0_bte_o,
    input   [7:0] wb_spi0_dat_i,
    input         wb_spi0_ack_i,
    input         wb_spi0_err_i,
    input         wb_spi0_rty_i,
    output [31:0] wb_ddr3A_adr_o,
    output [31:0] wb_ddr3A_dat_o,
    output  [3:0] wb_ddr3A_sel_o,
    output        wb_ddr3A_we_o,
    output        wb_ddr3A_cyc_o,
    output        wb_ddr3A_stb_o,
    output  [2:0] wb_ddr3A_cti_o,
    output  [1:0] wb_ddr3A_bte_o,
    input  [31:0] wb_ddr3A_dat_i,
    input         wb_ddr3A_ack_i,
    input         wb_ddr3A_err_i,
    input         wb_ddr3A_rty_i,
    output [31:0] wb_rom0_adr_o,
    output [31:0] wb_rom0_dat_o,
    output  [3:0] wb_rom0_sel_o,
    output        wb_rom0_we_o,
    output        wb_rom0_cyc_o,
    output        wb_rom0_stb_o,
    output  [2:0] wb_rom0_cti_o,
    output  [1:0] wb_rom0_bte_o,
    input  [31:0] wb_rom0_dat_i,
    input         wb_rom0_ack_i,
    input         wb_rom0_err_i,
    input         wb_rom0_rty_i,
    output [31:0] wb_hostif0_adr_o,
    output [31:0] wb_hostif0_dat_o,
    output  [3:0] wb_hostif0_sel_o,
    output        wb_hostif0_we_o,
    output        wb_hostif0_cyc_o,
    output        wb_hostif0_stb_o,
    output  [2:0] wb_hostif0_cti_o,
    output  [1:0] wb_hostif0_bte_o,
    input  [31:0] wb_hostif0_dat_i,
    input         wb_hostif0_ack_i,
    input         wb_hostif0_err_i,
    input         wb_hostif0_rty_i,
    output [31:0] wb_uart0_adr_o,
    output  [7:0] wb_uart0_dat_o,
    output  [3:0] wb_uart0_sel_o,
    output        wb_uart0_we_o,
    output        wb_uart0_cyc_o,
    output        wb_uart0_stb_o,
    output  [2:0] wb_uart0_cti_o,
    output  [1:0] wb_uart0_bte_o,
    input   [7:0] wb_uart0_dat_i,
    input         wb_uart0_ack_i,
    input         wb_uart0_err_i,
    input         wb_uart0_rty_i,
    output [31:0] wb_spi1_adr_o,
    output  [7:0] wb_spi1_dat_o,
    output  [3:0] wb_spi1_sel_o,
    output        wb_spi1_we_o,
    output        wb_spi1_cyc_o,
    output        wb_spi1_stb_o,
    output  [2:0] wb_spi1_cti_o,
    output  [1:0] wb_spi1_bte_o,
    input   [7:0] wb_spi1_dat_i,
    input         wb_spi1_ack_i,
    input         wb_spi1_err_i,
    input         wb_spi1_rty_i);

wire [31:0] wb_m2s_or1k_i_ddr3A_adr;
wire [31:0] wb_m2s_or1k_i_ddr3A_dat;
wire  [3:0] wb_m2s_or1k_i_ddr3A_sel;
wire        wb_m2s_or1k_i_ddr3A_we;
wire        wb_m2s_or1k_i_ddr3A_cyc;
wire        wb_m2s_or1k_i_ddr3A_stb;
wire  [2:0] wb_m2s_or1k_i_ddr3A_cti;
wire  [1:0] wb_m2s_or1k_i_ddr3A_bte;
wire [31:0] wb_s2m_or1k_i_ddr3A_dat;
wire        wb_s2m_or1k_i_ddr3A_ack;
wire        wb_s2m_or1k_i_ddr3A_err;
wire        wb_s2m_or1k_i_ddr3A_rty;
wire [31:0] wb_m2s_or1k_d_ddr3A_adr;
wire [31:0] wb_m2s_or1k_d_ddr3A_dat;
wire  [3:0] wb_m2s_or1k_d_ddr3A_sel;
wire        wb_m2s_or1k_d_ddr3A_we;
wire        wb_m2s_or1k_d_ddr3A_cyc;
wire        wb_m2s_or1k_d_ddr3A_stb;
wire  [2:0] wb_m2s_or1k_d_ddr3A_cti;
wire  [1:0] wb_m2s_or1k_d_ddr3A_bte;
wire [31:0] wb_s2m_or1k_d_ddr3A_dat;
wire        wb_s2m_or1k_d_ddr3A_ack;
wire        wb_s2m_or1k_d_ddr3A_err;
wire        wb_s2m_or1k_d_ddr3A_rty;
wire [31:0] wb_m2s_or1k_d_ddr3B_adr;
wire [31:0] wb_m2s_or1k_d_ddr3B_dat;
wire  [3:0] wb_m2s_or1k_d_ddr3B_sel;
wire        wb_m2s_or1k_d_ddr3B_we;
wire        wb_m2s_or1k_d_ddr3B_cyc;
wire        wb_m2s_or1k_d_ddr3B_stb;
wire  [2:0] wb_m2s_or1k_d_ddr3B_cti;
wire  [1:0] wb_m2s_or1k_d_ddr3B_bte;
wire [31:0] wb_s2m_or1k_d_ddr3B_dat;
wire        wb_s2m_or1k_d_ddr3B_ack;
wire        wb_s2m_or1k_d_ddr3B_err;
wire        wb_s2m_or1k_d_ddr3B_rty;
wire [31:0] wb_m2s_or1k_d_uart0_adr;
wire [31:0] wb_m2s_or1k_d_uart0_dat;
wire  [3:0] wb_m2s_or1k_d_uart0_sel;
wire        wb_m2s_or1k_d_uart0_we;
wire        wb_m2s_or1k_d_uart0_cyc;
wire        wb_m2s_or1k_d_uart0_stb;
wire  [2:0] wb_m2s_or1k_d_uart0_cti;
wire  [1:0] wb_m2s_or1k_d_uart0_bte;
wire [31:0] wb_s2m_or1k_d_uart0_dat;
wire        wb_s2m_or1k_d_uart0_ack;
wire        wb_s2m_or1k_d_uart0_err;
wire        wb_s2m_or1k_d_uart0_rty;
wire [31:0] wb_m2s_or1k_d_hostif0_adr;
wire [31:0] wb_m2s_or1k_d_hostif0_dat;
wire  [3:0] wb_m2s_or1k_d_hostif0_sel;
wire        wb_m2s_or1k_d_hostif0_we;
wire        wb_m2s_or1k_d_hostif0_cyc;
wire        wb_m2s_or1k_d_hostif0_stb;
wire  [2:0] wb_m2s_or1k_d_hostif0_cti;
wire  [1:0] wb_m2s_or1k_d_hostif0_bte;
wire [31:0] wb_s2m_or1k_d_hostif0_dat;
wire        wb_s2m_or1k_d_hostif0_ack;
wire        wb_s2m_or1k_d_hostif0_err;
wire        wb_s2m_or1k_d_hostif0_rty;
wire [31:0] wb_m2s_or1k_d_spi0_adr;
wire [31:0] wb_m2s_or1k_d_spi0_dat;
wire  [3:0] wb_m2s_or1k_d_spi0_sel;
wire        wb_m2s_or1k_d_spi0_we;
wire        wb_m2s_or1k_d_spi0_cyc;
wire        wb_m2s_or1k_d_spi0_stb;
wire  [2:0] wb_m2s_or1k_d_spi0_cti;
wire  [1:0] wb_m2s_or1k_d_spi0_bte;
wire [31:0] wb_s2m_or1k_d_spi0_dat;
wire        wb_s2m_or1k_d_spi0_ack;
wire        wb_s2m_or1k_d_spi0_err;
wire        wb_s2m_or1k_d_spi0_rty;
wire [31:0] wb_m2s_or1k_d_spi1_adr;
wire [31:0] wb_m2s_or1k_d_spi1_dat;
wire  [3:0] wb_m2s_or1k_d_spi1_sel;
wire        wb_m2s_or1k_d_spi1_we;
wire        wb_m2s_or1k_d_spi1_cyc;
wire        wb_m2s_or1k_d_spi1_stb;
wire  [2:0] wb_m2s_or1k_d_spi1_cti;
wire  [1:0] wb_m2s_or1k_d_spi1_bte;
wire [31:0] wb_s2m_or1k_d_spi1_dat;
wire        wb_s2m_or1k_d_spi1_ack;
wire        wb_s2m_or1k_d_spi1_err;
wire        wb_s2m_or1k_d_spi1_rty;
wire [31:0] wb_m2s_dbg_ddr3A_adr;
wire [31:0] wb_m2s_dbg_ddr3A_dat;
wire  [3:0] wb_m2s_dbg_ddr3A_sel;
wire        wb_m2s_dbg_ddr3A_we;
wire        wb_m2s_dbg_ddr3A_cyc;
wire        wb_m2s_dbg_ddr3A_stb;
wire  [2:0] wb_m2s_dbg_ddr3A_cti;
wire  [1:0] wb_m2s_dbg_ddr3A_bte;
wire [31:0] wb_s2m_dbg_ddr3A_dat;
wire        wb_s2m_dbg_ddr3A_ack;
wire        wb_s2m_dbg_ddr3A_err;
wire        wb_s2m_dbg_ddr3A_rty;
wire [31:0] wb_m2s_dbg_ddr3B_adr;
wire [31:0] wb_m2s_dbg_ddr3B_dat;
wire  [3:0] wb_m2s_dbg_ddr3B_sel;
wire        wb_m2s_dbg_ddr3B_we;
wire        wb_m2s_dbg_ddr3B_cyc;
wire        wb_m2s_dbg_ddr3B_stb;
wire  [2:0] wb_m2s_dbg_ddr3B_cti;
wire  [1:0] wb_m2s_dbg_ddr3B_bte;
wire [31:0] wb_s2m_dbg_ddr3B_dat;
wire        wb_s2m_dbg_ddr3B_ack;
wire        wb_s2m_dbg_ddr3B_err;
wire        wb_s2m_dbg_ddr3B_rty;
wire [31:0] wb_m2s_dbg_uart0_adr;
wire [31:0] wb_m2s_dbg_uart0_dat;
wire  [3:0] wb_m2s_dbg_uart0_sel;
wire        wb_m2s_dbg_uart0_we;
wire        wb_m2s_dbg_uart0_cyc;
wire        wb_m2s_dbg_uart0_stb;
wire  [2:0] wb_m2s_dbg_uart0_cti;
wire  [1:0] wb_m2s_dbg_uart0_bte;
wire [31:0] wb_s2m_dbg_uart0_dat;
wire        wb_s2m_dbg_uart0_ack;
wire        wb_s2m_dbg_uart0_err;
wire        wb_s2m_dbg_uart0_rty;
wire [31:0] wb_m2s_dbg_hostif0_adr;
wire [31:0] wb_m2s_dbg_hostif0_dat;
wire  [3:0] wb_m2s_dbg_hostif0_sel;
wire        wb_m2s_dbg_hostif0_we;
wire        wb_m2s_dbg_hostif0_cyc;
wire        wb_m2s_dbg_hostif0_stb;
wire  [2:0] wb_m2s_dbg_hostif0_cti;
wire  [1:0] wb_m2s_dbg_hostif0_bte;
wire [31:0] wb_s2m_dbg_hostif0_dat;
wire        wb_s2m_dbg_hostif0_ack;
wire        wb_s2m_dbg_hostif0_err;
wire        wb_s2m_dbg_hostif0_rty;
wire [31:0] wb_m2s_dbg_spi0_adr;
wire [31:0] wb_m2s_dbg_spi0_dat;
wire  [3:0] wb_m2s_dbg_spi0_sel;
wire        wb_m2s_dbg_spi0_we;
wire        wb_m2s_dbg_spi0_cyc;
wire        wb_m2s_dbg_spi0_stb;
wire  [2:0] wb_m2s_dbg_spi0_cti;
wire  [1:0] wb_m2s_dbg_spi0_bte;
wire [31:0] wb_s2m_dbg_spi0_dat;
wire        wb_s2m_dbg_spi0_ack;
wire        wb_s2m_dbg_spi0_err;
wire        wb_s2m_dbg_spi0_rty;
wire [31:0] wb_m2s_dbg_spi1_adr;
wire [31:0] wb_m2s_dbg_spi1_dat;
wire  [3:0] wb_m2s_dbg_spi1_sel;
wire        wb_m2s_dbg_spi1_we;
wire        wb_m2s_dbg_spi1_cyc;
wire        wb_m2s_dbg_spi1_stb;
wire  [2:0] wb_m2s_dbg_spi1_cti;
wire  [1:0] wb_m2s_dbg_spi1_bte;
wire [31:0] wb_s2m_dbg_spi1_dat;
wire        wb_s2m_dbg_spi1_ack;
wire        wb_s2m_dbg_spi1_err;
wire        wb_s2m_dbg_spi1_rty;
wire [31:0] wb_m2s_resize_spi0_adr;
wire [31:0] wb_m2s_resize_spi0_dat;
wire  [3:0] wb_m2s_resize_spi0_sel;
wire        wb_m2s_resize_spi0_we;
wire        wb_m2s_resize_spi0_cyc;
wire        wb_m2s_resize_spi0_stb;
wire  [2:0] wb_m2s_resize_spi0_cti;
wire  [1:0] wb_m2s_resize_spi0_bte;
wire [31:0] wb_s2m_resize_spi0_dat;
wire        wb_s2m_resize_spi0_ack;
wire        wb_s2m_resize_spi0_err;
wire        wb_s2m_resize_spi0_rty;
wire [31:0] wb_m2s_resize_uart0_adr;
wire [31:0] wb_m2s_resize_uart0_dat;
wire  [3:0] wb_m2s_resize_uart0_sel;
wire        wb_m2s_resize_uart0_we;
wire        wb_m2s_resize_uart0_cyc;
wire        wb_m2s_resize_uart0_stb;
wire  [2:0] wb_m2s_resize_uart0_cti;
wire  [1:0] wb_m2s_resize_uart0_bte;
wire [31:0] wb_s2m_resize_uart0_dat;
wire        wb_s2m_resize_uart0_ack;
wire        wb_s2m_resize_uart0_err;
wire        wb_s2m_resize_uart0_rty;
wire [31:0] wb_m2s_resize_spi1_adr;
wire [31:0] wb_m2s_resize_spi1_dat;
wire  [3:0] wb_m2s_resize_spi1_sel;
wire        wb_m2s_resize_spi1_we;
wire        wb_m2s_resize_spi1_cyc;
wire        wb_m2s_resize_spi1_stb;
wire  [2:0] wb_m2s_resize_spi1_cti;
wire  [1:0] wb_m2s_resize_spi1_bte;
wire [31:0] wb_s2m_resize_spi1_dat;
wire        wb_s2m_resize_spi1_ack;
wire        wb_s2m_resize_spi1_err;
wire        wb_s2m_resize_spi1_rty;

wb_mux
  #(.num_slaves (2),
    .MATCH_ADDR ({32'h00000000, 32'hf0000000}),
    .MATCH_MASK ({32'hf8000000, 32'hfffff000}))
 wb_mux_or1k_i
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i (wb_or1k_i_adr_i),
    .wbm_dat_i (wb_or1k_i_dat_i),
    .wbm_sel_i (wb_or1k_i_sel_i),
    .wbm_we_i  (wb_or1k_i_we_i),
    .wbm_cyc_i (wb_or1k_i_cyc_i),
    .wbm_stb_i (wb_or1k_i_stb_i),
    .wbm_cti_i (wb_or1k_i_cti_i),
    .wbm_bte_i (wb_or1k_i_bte_i),
    .wbm_dat_o (wb_or1k_i_dat_o),
    .wbm_ack_o (wb_or1k_i_ack_o),
    .wbm_err_o (wb_or1k_i_err_o),
    .wbm_rty_o (wb_or1k_i_rty_o),
    .wbs_adr_o ({wb_m2s_or1k_i_ddr3A_adr, wb_rom0_adr_o}),
    .wbs_dat_o ({wb_m2s_or1k_i_ddr3A_dat, wb_rom0_dat_o}),
    .wbs_sel_o ({wb_m2s_or1k_i_ddr3A_sel, wb_rom0_sel_o}),
    .wbs_we_o  ({wb_m2s_or1k_i_ddr3A_we, wb_rom0_we_o}),
    .wbs_cyc_o ({wb_m2s_or1k_i_ddr3A_cyc, wb_rom0_cyc_o}),
    .wbs_stb_o ({wb_m2s_or1k_i_ddr3A_stb, wb_rom0_stb_o}),
    .wbs_cti_o ({wb_m2s_or1k_i_ddr3A_cti, wb_rom0_cti_o}),
    .wbs_bte_o ({wb_m2s_or1k_i_ddr3A_bte, wb_rom0_bte_o}),
    .wbs_dat_i ({wb_s2m_or1k_i_ddr3A_dat, wb_rom0_dat_i}),
    .wbs_ack_i ({wb_s2m_or1k_i_ddr3A_ack, wb_rom0_ack_i}),
    .wbs_err_i ({wb_s2m_or1k_i_ddr3A_err, wb_rom0_err_i}),
    .wbs_rty_i ({wb_s2m_or1k_i_ddr3A_rty, wb_rom0_rty_i}));

wb_mux
  #(.num_slaves (6),
    .MATCH_ADDR ({32'h00000000, 32'h08000000, 32'h90000000, 32'h93000000, 32'hb0000000, 32'hc0000000}),
    .MATCH_MASK ({32'hf8000000, 32'hf8000000, 32'hffffffe0, 32'hfff00000, 32'hfffffff8, 32'hfffffff8}))
 wb_mux_or1k_d
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i (wb_or1k_d_adr_i),
    .wbm_dat_i (wb_or1k_d_dat_i),
    .wbm_sel_i (wb_or1k_d_sel_i),
    .wbm_we_i  (wb_or1k_d_we_i),
    .wbm_cyc_i (wb_or1k_d_cyc_i),
    .wbm_stb_i (wb_or1k_d_stb_i),
    .wbm_cti_i (wb_or1k_d_cti_i),
    .wbm_bte_i (wb_or1k_d_bte_i),
    .wbm_dat_o (wb_or1k_d_dat_o),
    .wbm_ack_o (wb_or1k_d_ack_o),
    .wbm_err_o (wb_or1k_d_err_o),
    .wbm_rty_o (wb_or1k_d_rty_o),
    .wbs_adr_o ({wb_m2s_or1k_d_ddr3A_adr, wb_m2s_or1k_d_ddr3B_adr, wb_m2s_or1k_d_uart0_adr, wb_m2s_or1k_d_hostif0_adr, wb_m2s_or1k_d_spi0_adr, wb_m2s_or1k_d_spi1_adr}),
    .wbs_dat_o ({wb_m2s_or1k_d_ddr3A_dat, wb_m2s_or1k_d_ddr3B_dat, wb_m2s_or1k_d_uart0_dat, wb_m2s_or1k_d_hostif0_dat, wb_m2s_or1k_d_spi0_dat, wb_m2s_or1k_d_spi1_dat}),
    .wbs_sel_o ({wb_m2s_or1k_d_ddr3A_sel, wb_m2s_or1k_d_ddr3B_sel, wb_m2s_or1k_d_uart0_sel, wb_m2s_or1k_d_hostif0_sel, wb_m2s_or1k_d_spi0_sel, wb_m2s_or1k_d_spi1_sel}),
    .wbs_we_o  ({wb_m2s_or1k_d_ddr3A_we, wb_m2s_or1k_d_ddr3B_we, wb_m2s_or1k_d_uart0_we, wb_m2s_or1k_d_hostif0_we, wb_m2s_or1k_d_spi0_we, wb_m2s_or1k_d_spi1_we}),
    .wbs_cyc_o ({wb_m2s_or1k_d_ddr3A_cyc, wb_m2s_or1k_d_ddr3B_cyc, wb_m2s_or1k_d_uart0_cyc, wb_m2s_or1k_d_hostif0_cyc, wb_m2s_or1k_d_spi0_cyc, wb_m2s_or1k_d_spi1_cyc}),
    .wbs_stb_o ({wb_m2s_or1k_d_ddr3A_stb, wb_m2s_or1k_d_ddr3B_stb, wb_m2s_or1k_d_uart0_stb, wb_m2s_or1k_d_hostif0_stb, wb_m2s_or1k_d_spi0_stb, wb_m2s_or1k_d_spi1_stb}),
    .wbs_cti_o ({wb_m2s_or1k_d_ddr3A_cti, wb_m2s_or1k_d_ddr3B_cti, wb_m2s_or1k_d_uart0_cti, wb_m2s_or1k_d_hostif0_cti, wb_m2s_or1k_d_spi0_cti, wb_m2s_or1k_d_spi1_cti}),
    .wbs_bte_o ({wb_m2s_or1k_d_ddr3A_bte, wb_m2s_or1k_d_ddr3B_bte, wb_m2s_or1k_d_uart0_bte, wb_m2s_or1k_d_hostif0_bte, wb_m2s_or1k_d_spi0_bte, wb_m2s_or1k_d_spi1_bte}),
    .wbs_dat_i ({wb_s2m_or1k_d_ddr3A_dat, wb_s2m_or1k_d_ddr3B_dat, wb_s2m_or1k_d_uart0_dat, wb_s2m_or1k_d_hostif0_dat, wb_s2m_or1k_d_spi0_dat, wb_s2m_or1k_d_spi1_dat}),
    .wbs_ack_i ({wb_s2m_or1k_d_ddr3A_ack, wb_s2m_or1k_d_ddr3B_ack, wb_s2m_or1k_d_uart0_ack, wb_s2m_or1k_d_hostif0_ack, wb_s2m_or1k_d_spi0_ack, wb_s2m_or1k_d_spi1_ack}),
    .wbs_err_i ({wb_s2m_or1k_d_ddr3A_err, wb_s2m_or1k_d_ddr3B_err, wb_s2m_or1k_d_uart0_err, wb_s2m_or1k_d_hostif0_err, wb_s2m_or1k_d_spi0_err, wb_s2m_or1k_d_spi1_err}),
    .wbs_rty_i ({wb_s2m_or1k_d_ddr3A_rty, wb_s2m_or1k_d_ddr3B_rty, wb_s2m_or1k_d_uart0_rty, wb_s2m_or1k_d_hostif0_rty, wb_s2m_or1k_d_spi0_rty, wb_s2m_or1k_d_spi1_rty}));

wb_mux
  #(.num_slaves (6),
    .MATCH_ADDR ({32'h00000000, 32'h08000000, 32'h90000000, 32'h93000000, 32'hb0000000, 32'hc0000000}),
    .MATCH_MASK ({32'hf8000000, 32'hf8000000, 32'hffffffe0, 32'hfff00000, 32'hfffffff8, 32'hfffffff8}))
 wb_mux_dbg
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i (wb_dbg_adr_i),
    .wbm_dat_i (wb_dbg_dat_i),
    .wbm_sel_i (wb_dbg_sel_i),
    .wbm_we_i  (wb_dbg_we_i),
    .wbm_cyc_i (wb_dbg_cyc_i),
    .wbm_stb_i (wb_dbg_stb_i),
    .wbm_cti_i (wb_dbg_cti_i),
    .wbm_bte_i (wb_dbg_bte_i),
    .wbm_dat_o (wb_dbg_dat_o),
    .wbm_ack_o (wb_dbg_ack_o),
    .wbm_err_o (wb_dbg_err_o),
    .wbm_rty_o (wb_dbg_rty_o),
    .wbs_adr_o ({wb_m2s_dbg_ddr3A_adr, wb_m2s_dbg_ddr3B_adr, wb_m2s_dbg_uart0_adr, wb_m2s_dbg_hostif0_adr, wb_m2s_dbg_spi0_adr, wb_m2s_dbg_spi1_adr}),
    .wbs_dat_o ({wb_m2s_dbg_ddr3A_dat, wb_m2s_dbg_ddr3B_dat, wb_m2s_dbg_uart0_dat, wb_m2s_dbg_hostif0_dat, wb_m2s_dbg_spi0_dat, wb_m2s_dbg_spi1_dat}),
    .wbs_sel_o ({wb_m2s_dbg_ddr3A_sel, wb_m2s_dbg_ddr3B_sel, wb_m2s_dbg_uart0_sel, wb_m2s_dbg_hostif0_sel, wb_m2s_dbg_spi0_sel, wb_m2s_dbg_spi1_sel}),
    .wbs_we_o  ({wb_m2s_dbg_ddr3A_we, wb_m2s_dbg_ddr3B_we, wb_m2s_dbg_uart0_we, wb_m2s_dbg_hostif0_we, wb_m2s_dbg_spi0_we, wb_m2s_dbg_spi1_we}),
    .wbs_cyc_o ({wb_m2s_dbg_ddr3A_cyc, wb_m2s_dbg_ddr3B_cyc, wb_m2s_dbg_uart0_cyc, wb_m2s_dbg_hostif0_cyc, wb_m2s_dbg_spi0_cyc, wb_m2s_dbg_spi1_cyc}),
    .wbs_stb_o ({wb_m2s_dbg_ddr3A_stb, wb_m2s_dbg_ddr3B_stb, wb_m2s_dbg_uart0_stb, wb_m2s_dbg_hostif0_stb, wb_m2s_dbg_spi0_stb, wb_m2s_dbg_spi1_stb}),
    .wbs_cti_o ({wb_m2s_dbg_ddr3A_cti, wb_m2s_dbg_ddr3B_cti, wb_m2s_dbg_uart0_cti, wb_m2s_dbg_hostif0_cti, wb_m2s_dbg_spi0_cti, wb_m2s_dbg_spi1_cti}),
    .wbs_bte_o ({wb_m2s_dbg_ddr3A_bte, wb_m2s_dbg_ddr3B_bte, wb_m2s_dbg_uart0_bte, wb_m2s_dbg_hostif0_bte, wb_m2s_dbg_spi0_bte, wb_m2s_dbg_spi1_bte}),
    .wbs_dat_i ({wb_s2m_dbg_ddr3A_dat, wb_s2m_dbg_ddr3B_dat, wb_s2m_dbg_uart0_dat, wb_s2m_dbg_hostif0_dat, wb_s2m_dbg_spi0_dat, wb_s2m_dbg_spi1_dat}),
    .wbs_ack_i ({wb_s2m_dbg_ddr3A_ack, wb_s2m_dbg_ddr3B_ack, wb_s2m_dbg_uart0_ack, wb_s2m_dbg_hostif0_ack, wb_s2m_dbg_spi0_ack, wb_s2m_dbg_spi1_ack}),
    .wbs_err_i ({wb_s2m_dbg_ddr3A_err, wb_s2m_dbg_ddr3B_err, wb_s2m_dbg_uart0_err, wb_s2m_dbg_hostif0_err, wb_s2m_dbg_spi0_err, wb_s2m_dbg_spi1_err}),
    .wbs_rty_i ({wb_s2m_dbg_ddr3A_rty, wb_s2m_dbg_ddr3B_rty, wb_s2m_dbg_uart0_rty, wb_s2m_dbg_hostif0_rty, wb_s2m_dbg_spi0_rty, wb_s2m_dbg_spi1_rty}));

wb_arbiter
  #(.num_masters (2))
 wb_arbiter_ddr3B
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_d_ddr3B_adr, wb_m2s_dbg_ddr3B_adr}),
    .wbm_dat_i ({wb_m2s_or1k_d_ddr3B_dat, wb_m2s_dbg_ddr3B_dat}),
    .wbm_sel_i ({wb_m2s_or1k_d_ddr3B_sel, wb_m2s_dbg_ddr3B_sel}),
    .wbm_we_i  ({wb_m2s_or1k_d_ddr3B_we, wb_m2s_dbg_ddr3B_we}),
    .wbm_cyc_i ({wb_m2s_or1k_d_ddr3B_cyc, wb_m2s_dbg_ddr3B_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_d_ddr3B_stb, wb_m2s_dbg_ddr3B_stb}),
    .wbm_cti_i ({wb_m2s_or1k_d_ddr3B_cti, wb_m2s_dbg_ddr3B_cti}),
    .wbm_bte_i ({wb_m2s_or1k_d_ddr3B_bte, wb_m2s_dbg_ddr3B_bte}),
    .wbm_dat_o ({wb_s2m_or1k_d_ddr3B_dat, wb_s2m_dbg_ddr3B_dat}),
    .wbm_ack_o ({wb_s2m_or1k_d_ddr3B_ack, wb_s2m_dbg_ddr3B_ack}),
    .wbm_err_o ({wb_s2m_or1k_d_ddr3B_err, wb_s2m_dbg_ddr3B_err}),
    .wbm_rty_o ({wb_s2m_or1k_d_ddr3B_rty, wb_s2m_dbg_ddr3B_rty}),
    .wbs_adr_o (wb_ddr3B_adr_o),
    .wbs_dat_o (wb_ddr3B_dat_o),
    .wbs_sel_o (wb_ddr3B_sel_o),
    .wbs_we_o  (wb_ddr3B_we_o),
    .wbs_cyc_o (wb_ddr3B_cyc_o),
    .wbs_stb_o (wb_ddr3B_stb_o),
    .wbs_cti_o (wb_ddr3B_cti_o),
    .wbs_bte_o (wb_ddr3B_bte_o),
    .wbs_dat_i (wb_ddr3B_dat_i),
    .wbs_ack_i (wb_ddr3B_ack_i),
    .wbs_err_i (wb_ddr3B_err_i),
    .wbs_rty_i (wb_ddr3B_rty_i));

wb_arbiter
  #(.num_masters (2))
 wb_arbiter_spi0
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_d_spi0_adr, wb_m2s_dbg_spi0_adr}),
    .wbm_dat_i ({wb_m2s_or1k_d_spi0_dat, wb_m2s_dbg_spi0_dat}),
    .wbm_sel_i ({wb_m2s_or1k_d_spi0_sel, wb_m2s_dbg_spi0_sel}),
    .wbm_we_i  ({wb_m2s_or1k_d_spi0_we, wb_m2s_dbg_spi0_we}),
    .wbm_cyc_i ({wb_m2s_or1k_d_spi0_cyc, wb_m2s_dbg_spi0_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_d_spi0_stb, wb_m2s_dbg_spi0_stb}),
    .wbm_cti_i ({wb_m2s_or1k_d_spi0_cti, wb_m2s_dbg_spi0_cti}),
    .wbm_bte_i ({wb_m2s_or1k_d_spi0_bte, wb_m2s_dbg_spi0_bte}),
    .wbm_dat_o ({wb_s2m_or1k_d_spi0_dat, wb_s2m_dbg_spi0_dat}),
    .wbm_ack_o ({wb_s2m_or1k_d_spi0_ack, wb_s2m_dbg_spi0_ack}),
    .wbm_err_o ({wb_s2m_or1k_d_spi0_err, wb_s2m_dbg_spi0_err}),
    .wbm_rty_o ({wb_s2m_or1k_d_spi0_rty, wb_s2m_dbg_spi0_rty}),
    .wbs_adr_o (wb_m2s_resize_spi0_adr),
    .wbs_dat_o (wb_m2s_resize_spi0_dat),
    .wbs_sel_o (wb_m2s_resize_spi0_sel),
    .wbs_we_o  (wb_m2s_resize_spi0_we),
    .wbs_cyc_o (wb_m2s_resize_spi0_cyc),
    .wbs_stb_o (wb_m2s_resize_spi0_stb),
    .wbs_cti_o (wb_m2s_resize_spi0_cti),
    .wbs_bte_o (wb_m2s_resize_spi0_bte),
    .wbs_dat_i (wb_s2m_resize_spi0_dat),
    .wbs_ack_i (wb_s2m_resize_spi0_ack),
    .wbs_err_i (wb_s2m_resize_spi0_err),
    .wbs_rty_i (wb_s2m_resize_spi0_rty));

wb_data_resize
  #(.aw  (32),
    .mdw (32),
    .sdw (8))
 wb_data_resize_spi0
   (.wbm_adr_i (wb_m2s_resize_spi0_adr),
    .wbm_dat_i (wb_m2s_resize_spi0_dat),
    .wbm_sel_i (wb_m2s_resize_spi0_sel),
    .wbm_we_i  (wb_m2s_resize_spi0_we),
    .wbm_cyc_i (wb_m2s_resize_spi0_cyc),
    .wbm_stb_i (wb_m2s_resize_spi0_stb),
    .wbm_cti_i (wb_m2s_resize_spi0_cti),
    .wbm_bte_i (wb_m2s_resize_spi0_bte),
    .wbm_dat_o (wb_s2m_resize_spi0_dat),
    .wbm_ack_o (wb_s2m_resize_spi0_ack),
    .wbm_err_o (wb_s2m_resize_spi0_err),
    .wbm_rty_o (wb_s2m_resize_spi0_rty),
    .wbs_adr_o (wb_spi0_adr_o),
    .wbs_dat_o (wb_spi0_dat_o),
    .wbs_we_o  (wb_spi0_we_o),
    .wbs_cyc_o (wb_spi0_cyc_o),
    .wbs_stb_o (wb_spi0_stb_o),
    .wbs_cti_o (wb_spi0_cti_o),
    .wbs_bte_o (wb_spi0_bte_o),
    .wbs_dat_i (wb_spi0_dat_i),
    .wbs_ack_i (wb_spi0_ack_i),
    .wbs_err_i (wb_spi0_err_i),
    .wbs_rty_i (wb_spi0_rty_i));

wb_arbiter
  #(.num_masters (3))
 wb_arbiter_ddr3A
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_i_ddr3A_adr, wb_m2s_or1k_d_ddr3A_adr, wb_m2s_dbg_ddr3A_adr}),
    .wbm_dat_i ({wb_m2s_or1k_i_ddr3A_dat, wb_m2s_or1k_d_ddr3A_dat, wb_m2s_dbg_ddr3A_dat}),
    .wbm_sel_i ({wb_m2s_or1k_i_ddr3A_sel, wb_m2s_or1k_d_ddr3A_sel, wb_m2s_dbg_ddr3A_sel}),
    .wbm_we_i  ({wb_m2s_or1k_i_ddr3A_we, wb_m2s_or1k_d_ddr3A_we, wb_m2s_dbg_ddr3A_we}),
    .wbm_cyc_i ({wb_m2s_or1k_i_ddr3A_cyc, wb_m2s_or1k_d_ddr3A_cyc, wb_m2s_dbg_ddr3A_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_i_ddr3A_stb, wb_m2s_or1k_d_ddr3A_stb, wb_m2s_dbg_ddr3A_stb}),
    .wbm_cti_i ({wb_m2s_or1k_i_ddr3A_cti, wb_m2s_or1k_d_ddr3A_cti, wb_m2s_dbg_ddr3A_cti}),
    .wbm_bte_i ({wb_m2s_or1k_i_ddr3A_bte, wb_m2s_or1k_d_ddr3A_bte, wb_m2s_dbg_ddr3A_bte}),
    .wbm_dat_o ({wb_s2m_or1k_i_ddr3A_dat, wb_s2m_or1k_d_ddr3A_dat, wb_s2m_dbg_ddr3A_dat}),
    .wbm_ack_o ({wb_s2m_or1k_i_ddr3A_ack, wb_s2m_or1k_d_ddr3A_ack, wb_s2m_dbg_ddr3A_ack}),
    .wbm_err_o ({wb_s2m_or1k_i_ddr3A_err, wb_s2m_or1k_d_ddr3A_err, wb_s2m_dbg_ddr3A_err}),
    .wbm_rty_o ({wb_s2m_or1k_i_ddr3A_rty, wb_s2m_or1k_d_ddr3A_rty, wb_s2m_dbg_ddr3A_rty}),
    .wbs_adr_o (wb_ddr3A_adr_o),
    .wbs_dat_o (wb_ddr3A_dat_o),
    .wbs_sel_o (wb_ddr3A_sel_o),
    .wbs_we_o  (wb_ddr3A_we_o),
    .wbs_cyc_o (wb_ddr3A_cyc_o),
    .wbs_stb_o (wb_ddr3A_stb_o),
    .wbs_cti_o (wb_ddr3A_cti_o),
    .wbs_bte_o (wb_ddr3A_bte_o),
    .wbs_dat_i (wb_ddr3A_dat_i),
    .wbs_ack_i (wb_ddr3A_ack_i),
    .wbs_err_i (wb_ddr3A_err_i),
    .wbs_rty_i (wb_ddr3A_rty_i));

wb_arbiter
  #(.num_masters (2))
 wb_arbiter_hostif0
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_d_hostif0_adr, wb_m2s_dbg_hostif0_adr}),
    .wbm_dat_i ({wb_m2s_or1k_d_hostif0_dat, wb_m2s_dbg_hostif0_dat}),
    .wbm_sel_i ({wb_m2s_or1k_d_hostif0_sel, wb_m2s_dbg_hostif0_sel}),
    .wbm_we_i  ({wb_m2s_or1k_d_hostif0_we, wb_m2s_dbg_hostif0_we}),
    .wbm_cyc_i ({wb_m2s_or1k_d_hostif0_cyc, wb_m2s_dbg_hostif0_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_d_hostif0_stb, wb_m2s_dbg_hostif0_stb}),
    .wbm_cti_i ({wb_m2s_or1k_d_hostif0_cti, wb_m2s_dbg_hostif0_cti}),
    .wbm_bte_i ({wb_m2s_or1k_d_hostif0_bte, wb_m2s_dbg_hostif0_bte}),
    .wbm_dat_o ({wb_s2m_or1k_d_hostif0_dat, wb_s2m_dbg_hostif0_dat}),
    .wbm_ack_o ({wb_s2m_or1k_d_hostif0_ack, wb_s2m_dbg_hostif0_ack}),
    .wbm_err_o ({wb_s2m_or1k_d_hostif0_err, wb_s2m_dbg_hostif0_err}),
    .wbm_rty_o ({wb_s2m_or1k_d_hostif0_rty, wb_s2m_dbg_hostif0_rty}),
    .wbs_adr_o (wb_hostif0_adr_o),
    .wbs_dat_o (wb_hostif0_dat_o),
    .wbs_sel_o (wb_hostif0_sel_o),
    .wbs_we_o  (wb_hostif0_we_o),
    .wbs_cyc_o (wb_hostif0_cyc_o),
    .wbs_stb_o (wb_hostif0_stb_o),
    .wbs_cti_o (wb_hostif0_cti_o),
    .wbs_bte_o (wb_hostif0_bte_o),
    .wbs_dat_i (wb_hostif0_dat_i),
    .wbs_ack_i (wb_hostif0_ack_i),
    .wbs_err_i (wb_hostif0_err_i),
    .wbs_rty_i (wb_hostif0_rty_i));

wb_arbiter
  #(.num_masters (2))
 wb_arbiter_uart0
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_d_uart0_adr, wb_m2s_dbg_uart0_adr}),
    .wbm_dat_i ({wb_m2s_or1k_d_uart0_dat, wb_m2s_dbg_uart0_dat}),
    .wbm_sel_i ({wb_m2s_or1k_d_uart0_sel, wb_m2s_dbg_uart0_sel}),
    .wbm_we_i  ({wb_m2s_or1k_d_uart0_we, wb_m2s_dbg_uart0_we}),
    .wbm_cyc_i ({wb_m2s_or1k_d_uart0_cyc, wb_m2s_dbg_uart0_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_d_uart0_stb, wb_m2s_dbg_uart0_stb}),
    .wbm_cti_i ({wb_m2s_or1k_d_uart0_cti, wb_m2s_dbg_uart0_cti}),
    .wbm_bte_i ({wb_m2s_or1k_d_uart0_bte, wb_m2s_dbg_uart0_bte}),
    .wbm_dat_o ({wb_s2m_or1k_d_uart0_dat, wb_s2m_dbg_uart0_dat}),
    .wbm_ack_o ({wb_s2m_or1k_d_uart0_ack, wb_s2m_dbg_uart0_ack}),
    .wbm_err_o ({wb_s2m_or1k_d_uart0_err, wb_s2m_dbg_uart0_err}),
    .wbm_rty_o ({wb_s2m_or1k_d_uart0_rty, wb_s2m_dbg_uart0_rty}),
    .wbs_adr_o (wb_m2s_resize_uart0_adr),
    .wbs_dat_o (wb_m2s_resize_uart0_dat),
    .wbs_sel_o (wb_m2s_resize_uart0_sel),
    .wbs_we_o  (wb_m2s_resize_uart0_we),
    .wbs_cyc_o (wb_m2s_resize_uart0_cyc),
    .wbs_stb_o (wb_m2s_resize_uart0_stb),
    .wbs_cti_o (wb_m2s_resize_uart0_cti),
    .wbs_bte_o (wb_m2s_resize_uart0_bte),
    .wbs_dat_i (wb_s2m_resize_uart0_dat),
    .wbs_ack_i (wb_s2m_resize_uart0_ack),
    .wbs_err_i (wb_s2m_resize_uart0_err),
    .wbs_rty_i (wb_s2m_resize_uart0_rty));

wb_data_resize
  #(.aw  (32),
    .mdw (32),
    .sdw (8))
 wb_data_resize_uart0
   (.wbm_adr_i (wb_m2s_resize_uart0_adr),
    .wbm_dat_i (wb_m2s_resize_uart0_dat),
    .wbm_sel_i (wb_m2s_resize_uart0_sel),
    .wbm_we_i  (wb_m2s_resize_uart0_we),
    .wbm_cyc_i (wb_m2s_resize_uart0_cyc),
    .wbm_stb_i (wb_m2s_resize_uart0_stb),
    .wbm_cti_i (wb_m2s_resize_uart0_cti),
    .wbm_bte_i (wb_m2s_resize_uart0_bte),
    .wbm_dat_o (wb_s2m_resize_uart0_dat),
    .wbm_ack_o (wb_s2m_resize_uart0_ack),
    .wbm_err_o (wb_s2m_resize_uart0_err),
    .wbm_rty_o (wb_s2m_resize_uart0_rty),
    .wbs_adr_o (wb_uart0_adr_o),
    .wbs_dat_o (wb_uart0_dat_o),
    .wbs_we_o  (wb_uart0_we_o),
    .wbs_cyc_o (wb_uart0_cyc_o),
    .wbs_stb_o (wb_uart0_stb_o),
    .wbs_cti_o (wb_uart0_cti_o),
    .wbs_bte_o (wb_uart0_bte_o),
    .wbs_dat_i (wb_uart0_dat_i),
    .wbs_ack_i (wb_uart0_ack_i),
    .wbs_err_i (wb_uart0_err_i),
    .wbs_rty_i (wb_uart0_rty_i));

wb_arbiter
  #(.num_masters (2))
 wb_arbiter_spi1
   (.wb_clk_i  (wb_clk_i),
    .wb_rst_i  (wb_rst_i),
    .wbm_adr_i ({wb_m2s_or1k_d_spi1_adr, wb_m2s_dbg_spi1_adr}),
    .wbm_dat_i ({wb_m2s_or1k_d_spi1_dat, wb_m2s_dbg_spi1_dat}),
    .wbm_sel_i ({wb_m2s_or1k_d_spi1_sel, wb_m2s_dbg_spi1_sel}),
    .wbm_we_i  ({wb_m2s_or1k_d_spi1_we, wb_m2s_dbg_spi1_we}),
    .wbm_cyc_i ({wb_m2s_or1k_d_spi1_cyc, wb_m2s_dbg_spi1_cyc}),
    .wbm_stb_i ({wb_m2s_or1k_d_spi1_stb, wb_m2s_dbg_spi1_stb}),
    .wbm_cti_i ({wb_m2s_or1k_d_spi1_cti, wb_m2s_dbg_spi1_cti}),
    .wbm_bte_i ({wb_m2s_or1k_d_spi1_bte, wb_m2s_dbg_spi1_bte}),
    .wbm_dat_o ({wb_s2m_or1k_d_spi1_dat, wb_s2m_dbg_spi1_dat}),
    .wbm_ack_o ({wb_s2m_or1k_d_spi1_ack, wb_s2m_dbg_spi1_ack}),
    .wbm_err_o ({wb_s2m_or1k_d_spi1_err, wb_s2m_dbg_spi1_err}),
    .wbm_rty_o ({wb_s2m_or1k_d_spi1_rty, wb_s2m_dbg_spi1_rty}),
    .wbs_adr_o (wb_m2s_resize_spi1_adr),
    .wbs_dat_o (wb_m2s_resize_spi1_dat),
    .wbs_sel_o (wb_m2s_resize_spi1_sel),
    .wbs_we_o  (wb_m2s_resize_spi1_we),
    .wbs_cyc_o (wb_m2s_resize_spi1_cyc),
    .wbs_stb_o (wb_m2s_resize_spi1_stb),
    .wbs_cti_o (wb_m2s_resize_spi1_cti),
    .wbs_bte_o (wb_m2s_resize_spi1_bte),
    .wbs_dat_i (wb_s2m_resize_spi1_dat),
    .wbs_ack_i (wb_s2m_resize_spi1_ack),
    .wbs_err_i (wb_s2m_resize_spi1_err),
    .wbs_rty_i (wb_s2m_resize_spi1_rty));

wb_data_resize
  #(.aw  (32),
    .mdw (32),
    .sdw (8))
 wb_data_resize_spi1
   (.wbm_adr_i (wb_m2s_resize_spi1_adr),
    .wbm_dat_i (wb_m2s_resize_spi1_dat),
    .wbm_sel_i (wb_m2s_resize_spi1_sel),
    .wbm_we_i  (wb_m2s_resize_spi1_we),
    .wbm_cyc_i (wb_m2s_resize_spi1_cyc),
    .wbm_stb_i (wb_m2s_resize_spi1_stb),
    .wbm_cti_i (wb_m2s_resize_spi1_cti),
    .wbm_bte_i (wb_m2s_resize_spi1_bte),
    .wbm_dat_o (wb_s2m_resize_spi1_dat),
    .wbm_ack_o (wb_s2m_resize_spi1_ack),
    .wbm_err_o (wb_s2m_resize_spi1_err),
    .wbm_rty_o (wb_s2m_resize_spi1_rty),
    .wbs_adr_o (wb_spi1_adr_o),
    .wbs_dat_o (wb_spi1_dat_o),
    .wbs_we_o  (wb_spi1_we_o),
    .wbs_cyc_o (wb_spi1_cyc_o),
    .wbs_stb_o (wb_spi1_stb_o),
    .wbs_cti_o (wb_spi1_cti_o),
    .wbs_bte_o (wb_spi1_bte_o),
    .wbs_dat_i (wb_spi1_dat_i),
    .wbs_ack_i (wb_spi1_ack_i),
    .wbs_err_i (wb_spi1_err_i),
    .wbs_rty_i (wb_spi1_rty_i));

endmodule
