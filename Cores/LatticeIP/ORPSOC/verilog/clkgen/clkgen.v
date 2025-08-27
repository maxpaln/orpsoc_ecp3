//////////////////////////////////////////////////////////////////////
//
// clkgen
//
// Handles clock and reset generation for rest of design
//
//
//////////////////////////////////////////////////////////////////////
////                                                              ////
//// Copyright (C) 2009, 2010 Authors and OPENCORES.ORG           ////
////                                                              ////
//// This source file may be used and distributed without         ////
//// restriction provided that this copyright statement is not    ////
//// removed from the file and that any derivative work contains  ////
//// the original copyright notice and the associated disclaimer. ////
////                                                              ////
//// This source file is free software; you can redistribute it   ////
//// and/or modify it under the terms of the GNU Lesser General   ////
//// Public License as published by the Free Software Foundation; ////
//// either version 2.1 of the License, or (at your option) any   ////
//// later version.                                               ////
////                                                              ////
//// This source is distributed in the hope that it will be       ////
//// useful, but WITHOUT ANY WARRANTY; without even the implied   ////
//// warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR      ////
//// PURPOSE.  See the GNU Lesser General Public License for more ////
//// details.                                                     ////
////                                                              ////
//// You should have received a copy of the GNU Lesser General    ////
//// Public License along with this source; if not, download it   ////
//// from http://www.opencores.org/lgpl.shtml                     ////
////                                                              ////
//////////////////////////////////////////////////////////////////////
//
// A simple implementation for the main generic ORPSoC simulations
//

`ifdef RTL_SIM
  `include "test-defines.v"
  `include "orpsoc-testbench-defines.v"
`endif

module clkgen # (
  parameter JTAG_DEBUG   = "TRUE",
  parameter ECP5_DDR3    = "TRUE"
  ) (
  input clk_pad_i,
  input rst_n_pad_i,
  input tck_pad_i,
  input ddr3_clk_good,
  output wb_rst,
  output ddr3_rst_n,
  output rst_tck,
  output clk_wb,
  output clk_125,
  output clk_tck,
  output clk_osc
);

  ////////////////////////////////////////////////////////////////////////
  // Reset Generation
  //
  // TODO: Include PLL Lock signal in this logic.
  ////////////////////////////////////////////////////////////////////////

  wire        pll_lock;
  wire        pll_rst;
  wire        ddr3_clk_good_int;
  reg         wb_rst_dlyd;
  reg  [31:0] wb_rst_cnt = 'b0; // simulation uses initial values, silicon inits to zero based on FF syntax below;
 
  // Define length of each reset.
  //
  // WB reset should be longer than DDR3 reset  by at least 500us
  //
  // To extend the wishbone reset use one of the values below - useful if Reveal
  // is needed to capture post-reset activity
  //   localparam  num_wb_rst_cycles   = 'd45000000; // ~18s @ 2.5 MHz OSC Clock
  //   localparam  num_wb_rst_cycles   = 'd30000000; // ~12s @ 2.5 MHz OSC Clock

  `ifdef SIM
  localparam  num_ddr3_rst_cycles = 'd625;  // 250us @ 2.5 MHz OSC Clock
  localparam  num_wb_rst_cycles   = 'd1000; // 400us @ 2.5 MHz OSC Clock
  `else
  localparam  num_ddr3_rst_cycles = 'd1250; // 500us @ 2.5 MHz OSC Clock
  localparam  num_wb_rst_cycles   = 'd5000; // 2ms @ 2.5 MHz OSC Clock
  `endif

  always@(posedge clk_osc)
  begin
    if (!rst_n_pad_i) begin         // On External Reset init counters and assert resets
      wb_rst_dlyd           <= 1'b0;
      wb_rst_cnt            <=  'b0;
    end else begin                 // When reset is released or on Power Up go through reset process.
      if (wb_rst_cnt == num_wb_rst_cycles) begin
        wb_rst_dlyd         <= ddr3_clk_good_int;
        wb_rst_cnt          <= num_wb_rst_cycles;
      end else begin
        wb_rst_dlyd         <= 1'b0;
        wb_rst_cnt          <= wb_rst_cnt + 1;
      end
    end
  end
  
  assign pll_rst            = !rst_n_pad_i;
  assign wb_rst             = ~wb_rst_dlyd;

  // Reset Logic
  generate
    if (ECP5_DDR3 == "TRUE") begin : ecp5_ddr3
      reg         ddr3_rst_dlyd;
      reg  [31:0] ddr3_rst_cnt = 'b0; // simulation uses initial values, silicon inits to zero based on FF syntax below
   
      always@(posedge clk_osc)
      begin
        if (!rst_n_pad_i) begin         // On External Reset init counters and assert resets
          ddr3_rst_dlyd         <= 1'b0;
          ddr3_rst_cnt          <=  'b0;
        end else begin                 // When reset is released or on Power Up go through reset process.
          if (ddr3_rst_cnt == num_ddr3_rst_cycles) begin
            ddr3_rst_dlyd       <= 1'b1;
            ddr3_rst_cnt        <= num_ddr3_rst_cycles;
          end else begin
            ddr3_rst_dlyd       <= 1'b0;
            ddr3_rst_cnt        <= ddr3_rst_cnt + 1;
          end
        end
      end

      assign ddr3_rst_n         = ddr3_rst_dlyd;
      assign ddr3_clk_good_int  = ddr3_clk_good;
    end else begin : no_ecp5_ddr3
      assign ddr3_rst_n         = 1'b0;
      assign ddr3_clk_good_int  = 1'b1;
    end
  endgenerate

  ////////////////////////////////////////////////////////////////////////
  // PLL and Oscillator Instantiation
  ////////////////////////////////////////////////////////////////////////

  pll_IP_LNB i_pll_ecp5 (
    .CLKI(clk_pad_i),
    .RST(pll_rst),
    .LOCK(pll_lock),
    .CLKOP(),             //   375 MHz
    .CLKOS(),             // 93.75 MHz
    .CLKOS2(clk_125),     //   125 MHz
    .CLKOS3(clk_wb)       //    75 MHz
  );

  // Instatiate Oscillator for Reset Generation Logic
  OSCG OSCG0 (
    .OSC                    (clk_osc)
  );
  defparam OSCG0.DIV        = 128;
   
  ////////////////////////////////////////////////////////////////////////
  // JTAG Debug Clocks and Reset
  ////////////////////////////////////////////////////////////////////////

  generate
    if (JTAG_DEBUG == "TRUE") begin : jtag_clks_and_resets
      assign clk_tck = tck_pad_i;

      reg [1:0] rst_tmp;

      always @ (posedge clk_tck or negedge rst_n_pad_i)
        if (!rst_n_pad_i)
          rst_tmp                <= 2'b11;
        else
          rst_tmp                <= {1'b0,rst_tmp[1]};

      assign rst_tck = rst_tmp[0];
    end else begin : no_jtag_clks_and_resets
      assign clk_tck = 0;
      assign rst_tck = 1;
    end
  endgenerate

endmodule

