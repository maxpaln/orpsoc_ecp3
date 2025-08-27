module hostif (
  input                      wb_clk,
  input                      wb_rst,
  input                      wbs_d_hostif_cyc,
  input                      wbs_d_hostif_stb,
  input  [2:0]               wbs_d_hostif_cti,
  input  [1:0]               wbs_d_hostif_bte,
  input  [3:0]               wbs_d_hostif_sel,
  input                      wbs_d_hostif_we ,
  input  [31:0]              wbs_d_hostif_adr,
  input  [31:0]              wbs_d_hostif_dat_i,
  output reg [31:0]          wbs_d_hostif_dat_o,
  output reg                 wbs_d_hostif_ack,
  output reg                 wbs_d_hostif_err,
  output reg [7:0]           hostif_irq
);

localparam [2:0]
  IDLE                       = 'h0,
  WRITE                      = 'h1,
  READ                       = 'h2,
  PAUSE                      = 'h3;


// Manually copied from hostIfMapping.h
localparam WATCHDOG          = 32'h0001F818;
localparam BOOTCSR           = 32'h0001F908;
localparam BOOTCFG           = 32'h0001F81C;
localparam HOSTIF_TEST       = 32'h00000000;

reg [2:0]     wb_state;

integer       bootcsr_cnt;
localparam    BOOTCSR_COPY_DONE_CNT = 15;

always @(posedge wb_clk or posedge wb_rst)
  if (wb_rst == 1'b1) begin
    wb_state                 <= IDLE;
    wbs_d_hostif_dat_o       <= 0;
    wbs_d_hostif_ack         <= 0;
    wbs_d_hostif_err         <= 0;
    bootcsr_cnt              <= 0;
  end else begin
    case (wb_state)
      IDLE : begin
        wbs_d_hostif_dat_o   <= 0;
        wbs_d_hostif_ack     <= 0;
        wbs_d_hostif_err     <= 0;

        if (wbs_d_hostif_cyc && wbs_d_hostif_stb) begin
          if (wbs_d_hostif_we) begin
            wb_state         <= WRITE;
          end else begin
            wb_state         <= READ;
          end
        end
      end
      WRITE : begin
        wbs_d_hostif_ack     <= 1'b1;
        $display("HOSTIF Write: address %h : Value %h", wbs_d_hostif_adr, wbs_d_hostif_dat_i);
        if (wbs_d_hostif_dat_i == 32'hdeadbeef) begin
          $finish();
        end
        wb_state             <= PAUSE;
      end
      READ : begin
        case (wbs_d_hostif_adr)
          WATCHDOG       : begin
            wbs_d_hostif_dat_o <= 32'h00000400;
            $display("WATCHDOG Read: Replied with value 0x400");
          end
          BOOTCSR        : begin
            if (bootcsr_cnt == 0) begin
              wbs_d_hostif_dat_o <= 32'h0005; // 0x0005 = Max WD Bites
              $display("BOOTCSR Read: Replied with Max Bites=5:             value 0x0005");
            end else if (bootcsr_cnt == 1) begin
              wbs_d_hostif_dat_o <= 32'h0000; // 0x0400 = NO Primary Image
              $display("BOOTCSR Read: Replied with NOIMAGE=0:               value 0x0000");
            end else if (bootcsr_cnt == BOOTCSR_COPY_DONE_CNT) begin
              wbs_d_hostif_dat_o <= 32'h2000; // 0x2000 = Copy Done, CRC Fail, 0x2800 = Copy Done, CRC Pass
              $display("BOOTCSR Read: Replied with Copy Done, CRC Failed:   value 0x2000");
            end else if (bootcsr_cnt == BOOTCSR_COPY_DONE_CNT+1) begin
              wbs_d_hostif_dat_o <= 32'h0400; // 0x0400 = NO Primary Image
              $display("BOOTCSR Read: Replied with NOIMAGE=1:               value 0x0400");
            end else if (bootcsr_cnt == 2*BOOTCSR_COPY_DONE_CNT) begin
              wbs_d_hostif_dat_o <= 32'h1000; // 0x2000 = Copy Done, CRC Fail, 0x2800 = Copy Done, CRC Pass, 0x1000 = MAC Copy Done, CRC Fail, 0x1800 = MAC Copy Done, CRC Pass
              $display("BOOTCSR Read: Replied with MAC Copy Done, CRC Fail: value 0x1000");
            end else if (bootcsr_cnt == 3*BOOTCSR_COPY_DONE_CNT) begin
              wbs_d_hostif_dat_o <= 32'h1800; // 0x2000 = Copy Done, CRC Fail, 0x2800 = Copy Done, CRC Pass, 0x1000 = MAC Copy Done, CRC Fail, 0x1800 = MAC Copy Done, CRC Pass
              $display("BOOTCSR Read: Replied with MAC Copy Done, CRC Pass: value 0x1800");
            end else begin
              wbs_d_hostif_dat_o <= 32'h0000; // 0x0 = No status updates
              $display("BOOTCSR Read: Replied with No Update:               value 0x0000");
            end
            bootcsr_cnt       <= bootcsr_cnt + 1;
          end
          BOOTCFG : begin
            wbs_d_hostif_dat_o <= 32'h000020A8;
            $display("HOSTIF BOOTCFG: Replied with value 0x000020A8");
          end
          HOSTIF_TEST    : begin
            wbs_d_hostif_dat_o <= 32'h5050A0A0;
            $display("HOSTIF Test Read: Replied with value 0x5050A0A0");
          end
          default        : begin
            wbs_d_hostif_dat_o <= 32'hDEADBEEF;
            $display("UNKNOWN HOSTIF Address Read: Replied with value 0xDEADBEEF");
          end
        endcase
        wbs_d_hostif_ack     <= 1'b1;
        wb_state             <= PAUSE;
      end
      PAUSE : begin
        wbs_d_hostif_dat_o   <= 0;
        wbs_d_hostif_ack     <= 0;
        wbs_d_hostif_err     <= 0;
        wb_state             <= IDLE;
      end
    endcase
  end

endmodule
