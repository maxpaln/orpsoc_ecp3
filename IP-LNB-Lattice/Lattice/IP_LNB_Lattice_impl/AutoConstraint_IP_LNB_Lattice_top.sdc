
#Begin clock constraint
define_clock -name {IP_LNB_Lattice_top|RGMIIB_RXC} {p:IP_LNB_Lattice_top|RGMIIB_RXC} -period 2.568 -clockgroup Autoconstr_clkgroup_0 -rise 0.000 -fall 1.284 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {IP_LNB_Lattice_top|RGMIIA_RXC} {p:IP_LNB_Lattice_top|RGMIIA_RXC} -period 2.568 -clockgroup Autoconstr_clkgroup_1 -rise 0.000 -fall 1.284 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {pll_IP_LNB|CLKOS3_inferred_clock} {n:pll_IP_LNB|CLKOS3_inferred_clock} -period 12.392 -clockgroup Autoconstr_clkgroup_2 -rise 0.000 -fall 6.196 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {ddr_clks_ddr3_mem_ctrl|sclk_inferred_clock} {n:ddr_clks_ddr3_mem_ctrl|sclk_inferred_clock} -period 3.295 -clockgroup Autoconstr_clkgroup_3 -rise 0.000 -fall 1.648 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {ddr_clks_ddr3_mem_ctrl|clkos} {n:ddr_clks_ddr3_mem_ctrl|clkos} -period 2.255 -clockgroup Autoconstr_clkgroup_4 -rise 0.000 -fall 1.127 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {orpsoc_top_Z16|clk_125} {n:orpsoc_top_Z16|clk_125} -period 3.911 -clockgroup Autoconstr_clkgroup_5 -rise 0.000 -fall 1.955 -route 0.000 
#End clock constraint

#Begin clock constraint
define_clock -name {clkgen_TRUE_TRUE_1250_5000|clk_osc_inferred_clock} {n:clkgen_TRUE_TRUE_1250_5000|clk_osc_inferred_clock} -period 412.903 -clockgroup Autoconstr_clkgroup_6 -rise 0.000 -fall 206.452 -route 0.000 
#End clock constraint
