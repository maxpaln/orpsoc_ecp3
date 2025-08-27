`define ECP5_DDR3
//`define EBR_RAM
//`define ECP5_LPDDR3
`define ext_or1k_rst 1

`ifdef ECP5_DDR3
  `include "ddr3_sdram_mem_params_ddr3_mem_ctrl.v"
  `define MEM_TYPE "ECP5_DDR3"
`elsif ECP5_LPDDR3
  `include "lpddr3_sdram_mem_params_lpddr3_ctrl_ip_inst.v"
  `define MEM_TYPE "ECP5_LPDDR3"
`elsif EBR_RAM
  `define MEM_TYPE "EBR_RAM"
`else
  ERROR_unsupported_memory_configuration
`endif

// end of included module defines - keep this comment line here
