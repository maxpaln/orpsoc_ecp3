`define ddr3_mem_ctrl_GEAR_MODE "X2"
`define ddr3_mem_ctrl_ECP3_8_0

`define ddr3_mem_ctrl_sg25E

`ifdef ddr3_mem_ctrl_sg187E
 `define ddr3_mem_ctrl_X_FAC 4
`else
 `define ddr3_mem_ctrl_X_FAC 2
`endif 

`define ddr3_mem_ctrl_DATA_WIDTH 16
`define ddr3_mem_ctrl_DATA_SIZE_16
`define ddr3_mem_ctrl_x4
`define ddr3_mem_ctrl_DQSD_4
`define ddr3_mem_ctrl_DQS_WIDTH 4
`define ddr3_mem_ctrl_DQS_WIDTH_4
`define ddr3_mem_ctrl_DMSIZE 4

`define ddr3_mem_ctrl_BRST_CNT_EN
`ifdef ddr3_mem_ctrl_X4_GEAR
`define ddr3_mem_ctrl_DATA_X 8
`define ddr3_mem_ctrl_TIME_X 2
`else
`define ddr3_mem_ctrl_DATA_X 4
`define ddr3_mem_ctrl_TIME_X 1
`endif
`define ddr3_mem_ctrl_DSIZE `ddr3_mem_ctrl_DATA_WIDTH*`ddr3_mem_ctrl_DATA_X
`define ddr3_mem_ctrl_USER_DM `ddr3_mem_ctrl_DSIZE/8
`define ddr3_mem_ctrl_DQSW 4
`define ddr3_mem_ctrl_ROW_WIDTH 14
`define ddr3_mem_ctrl_ROW_WIDTH_GT_13

`define ddr3_mem_ctrl_COL_WIDTH 11
`define ddr3_mem_ctrl_COL_WIDTH_EQ_11
`define ddr3_mem_ctrl_COL_WIDTH_GT_10

`define ddr3_mem_ctrl_CS_WIDTH 1
`define ddr3_mem_ctrl_CS_WIDTH_1

`ifdef ddr3_mem_ctrl_RDIMM
  `define ddr3_mem_ctrl_TSTAB 11'd1200
  `define ddr3_mem_ctrl_DESEL
  `ifdef ddr3_mem_ctrl_CS_WIDTH_1
    `define ddr3_mem_ctrl_CS_WIDTH_BB 2
  `else
    `define ddr3_mem_ctrl_CS_WIDTH_BB `ddr3_mem_ctrl_CS_WIDTH
  `endif
`else
  `define ddr3_mem_ctrl_CS_WIDTH_BB `ddr3_mem_ctrl_CS_WIDTH
`endif
`define ddr3_mem_ctrl_BANK_WIDTH 3
`define ddr3_mem_ctrl_BSIZE 3
`define ddr3_mem_ctrl_ADDR_WIDTH 28

`define ddr3_mem_ctrl_USER_SLOT_SIZE_1
`define ddr3_mem_ctrl_WL_DQS_WIDTH (`ddr3_mem_ctrl_DQS_WIDTH * `ddr3_mem_ctrl_CS_WIDTH)
`define ddr3_mem_ctrl_CLKO_WIDTH 1
`define ddr3_mem_ctrl_CLKO_WIDTH_1
`define ddr3_mem_ctrl_CKE_WIDTH 1

`define ddr3_mem_ctrl_AR_BURST_EN 3'd0
`define ddr3_mem_ctrl_AR_BURST_8

`define ddr3_mem_ctrl_WrRqDDelay 2'd2
`define ddr3_mem_ctrl_MRS0_INIT 16'b0001001100100001
`define ddr3_mem_ctrl_MRS1_INIT 16'b0000000000000100
`define ddr3_mem_ctrl_MRS2_INIT 16'b0000001000000000
`define ddr3_mem_ctrl_MRS3_INIT 16'b0000000000000000

`define ddr3_mem_ctrl_INIT_WR_LAT 5

`define ddr3_mem_ctrl_TRCD 2'd2
`define ddr3_mem_ctrl_TRRD 2'd2
`define ddr3_mem_ctrl_TRP 2'd2
`define ddr3_mem_ctrl_TWR 2'd3
`define ddr3_mem_ctrl_TRAS 3'd6
`define ddr3_mem_ctrl_TRC 4'd8
`define ddr3_mem_ctrl_TRTP 2'd2
`define ddr3_mem_ctrl_TWTR 2'd2
`define ddr3_mem_ctrl_TCKESR 2'd2
`define ddr3_mem_ctrl_TZQOPER 8'd128
`define ddr3_mem_ctrl_TZQS 6'd32
`define ddr3_mem_ctrl_TMRD 2'd2
`define ddr3_mem_ctrl_TPD 2'd2
`define ddr3_mem_ctrl_TXPDLL 3'd5
`define ddr3_mem_ctrl_TCKE 2'd2
`define ddr3_mem_ctrl_TXPR 5'd19
`define ddr3_mem_ctrl_TMOD 3'd6
`define ddr3_mem_ctrl_TZQINIT 9'd256
`define ddr3_mem_ctrl_TRFC 5'd17
`define ddr3_mem_ctrl_TFAW 4'd8
`define ddr3_mem_ctrl_TREFI 16'd1182
`define ddr3_mem_ctrl_TWLMRD 5'd20
`define ddr3_mem_ctrl_TWLDQSEN 4'd13
`define ddr3_mem_ctrl_TODTH4 2'd2
`define ddr3_mem_ctrl_TODTH8 2'd3
`define ddr3_mem_ctrl_TWLO 2'd2
`define ddr3_mem_ctrl_TRCD_WIDTH 2
`define ddr3_mem_ctrl_TRRD_WIDTH 2
`define ddr3_mem_ctrl_TRP_WIDTH 2
`define ddr3_mem_ctrl_TWR_WIDTH 2
`define ddr3_mem_ctrl_TRAS_WIDTH 3
`define ddr3_mem_ctrl_TRC_WIDTH 4
`define ddr3_mem_ctrl_TRTP_WIDTH 2
`define ddr3_mem_ctrl_TWTR_WIDTH 2
`define ddr3_mem_ctrl_TCKESR_WIDTH 2
`define ddr3_mem_ctrl_TZQOPER_WIDTH 8
`define ddr3_mem_ctrl_TZQS_WIDTH 6
`define ddr3_mem_ctrl_TMRD_WIDTH 2
`define ddr3_mem_ctrl_TPD_WIDTH 2
`define ddr3_mem_ctrl_TXPDLL_WIDTH 3
`define ddr3_mem_ctrl_TXPR_WIDTH 5
`define ddr3_mem_ctrl_TMOD_WIDTH 3
`define ddr3_mem_ctrl_TZQINIT_WIDTH 9
`define ddr3_mem_ctrl_TRFC_WIDTH 5
`define ddr3_mem_ctrl_TFAW_WIDTH 4
`define ddr3_mem_ctrl_TCKE_WIDTH 2
`define ddr3_mem_ctrl_TREFI_WIDTH 16
`define ddr3_mem_ctrl_TWLMRD_WIDTH 5
`define ddr3_mem_ctrl_TWLDQSEN_WIDTH 4
`define ddr3_mem_ctrl_TODTH4_WIDTH 2
`define ddr3_mem_ctrl_TODTH8_WIDTH 2
`define ddr3_mem_ctrl_TWLO_WIDTH 2

`define ddr3_mem_ctrl_AL 0
`define ddr3_mem_ctrl_CL 3
`define ddr3_mem_ctrl_CWL 3
`define ddr3_mem_ctrl_CL_WIDTH 4
`define ddr3_mem_ctrl_RL_WIDTH 4
`define ddr3_mem_ctrl_WL_WIDTH 4
`define ddr3_mem_ctrl_AL_WIDTH 2
`define ddr3_mem_ctrl_CWL_WIDTH 3

`define ddr3_mem_ctrl_NO_WRITE_LEVEL
`define ddr3_mem_ctrl_ENB_MEM_RST
`define ddr3_mem_ctrl_REFCLK_PERIOD_BY2 20000
`define ddr3_mem_ctrl_PLL_FIN "25"
`define ddr3_mem_ctrl_PLL_FOUT "300"
`define ddr3_mem_ctrl_PMI_PLL
 `ifdef ddr3_mem_ctrl_x4
`else
  `ifdef ddr3_mem_ctrl_NO_WRITE_LEVEL
     `define ddr3_mem_ctrl_TRC_DQS0 0
     `define ddr3_mem_ctrl_TRC_DQS1 0
     `define ddr3_mem_ctrl_TRC_DQS2 0
     `define ddr3_mem_ctrl_TRC_DQS3 0
     `define ddr3_mem_ctrl_TRC_DQS4 0
     `define ddr3_mem_ctrl_TRC_DQS5 0
     `define ddr3_mem_ctrl_TRC_DQS6 0
     `define ddr3_mem_ctrl_TRC_DQS7 0
     `define ddr3_mem_ctrl_TRC_DQS8 0
     `define ddr3_mem_ctrl_TRC_DQS9 0
     `define ddr3_mem_ctrl_TRC_DQS10 0
     `define ddr3_mem_ctrl_TRC_DQS11 0
     `define ddr3_mem_ctrl_TRC_DQS12 0
     `define ddr3_mem_ctrl_TRC_DQS13 0
     `define ddr3_mem_ctrl_TRC_DQS14 0
     `define ddr3_mem_ctrl_TRC_DQS15 0
     `define ddr3_mem_ctrl_TRC_DQS16 0
     `define ddr3_mem_ctrl_TRC_DQS17 0
  `else
     `define ddr3_mem_ctrl_TRC_DQS0 100
     `define ddr3_mem_ctrl_TRC_DQS1 100
     `define ddr3_mem_ctrl_TRC_DQS2 100
     `define ddr3_mem_ctrl_TRC_DQS3 100
     `define ddr3_mem_ctrl_TRC_DQS4 100
     `define ddr3_mem_ctrl_TRC_DQS5 100
     `define ddr3_mem_ctrl_TRC_DQS6 100
     `define ddr3_mem_ctrl_TRC_DQS7 100
     `define ddr3_mem_ctrl_TRC_DQS8 100
     `define ddr3_mem_ctrl_TRC_DQS9 100
     `define ddr3_mem_ctrl_TRC_DQS10 100
     `define ddr3_mem_ctrl_TRC_DQS11 100
     `define ddr3_mem_ctrl_TRC_DQS12 100
     `define ddr3_mem_ctrl_TRC_DQS13 100
     `define ddr3_mem_ctrl_TRC_DQS14 100
     `define ddr3_mem_ctrl_TRC_DQS15 100
     `define ddr3_mem_ctrl_TRC_DQS16 100
     `define ddr3_mem_ctrl_TRC_DQS17 100
  `endif
`endif

 `define ddr3_mem_ctrl_PHY_REG
 `define ddr3_mem_ctrl_PHY_REG_P2

`define ddr3_mem_ctrl_WL_RTT_NOM 3'b001
`define ddr3_mem_ctrl_WL_RNK0_RTT_NOM 3'b010
`define ddr3_mem_ctrl_WL_RNK1_RTT_NOM 3'b011
`define ddr3_mem_ctrl_DQS_TRC_DEL 0.2
`define ddr3_mem_ctrl_DQ_TRC_DEL 0.2
`define ddr3_mem_ctrl_DM_TRC_DEL 0.2

`define ddr3_mem_ctrl_WL_DQS_PHASE_DLY 0
`define ddr3_mem_ctrl_WL_DQS_PHASE_DLY_CNT 8'd0
`define ddr3_mem_ctrl_DMY_WIDTH 32
`define ddr3_mem_ctrl_DMY_MSK_WIDTH 4
`define ddr3_mem_ctrl_LATTICE_MAC
`define ddr3_mem_ctrl_WL_VAL "1T"
