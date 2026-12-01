export DESIGN_NICKNAME = clock_div
export DESIGN_NAME = clock_div
export PLATFORM = sky130hd
export VERILOG_FILES = $(DESIGN_HOME)/src/$(DESIGN_NICKNAME)/clock_div.v
export SDC_FILE = $(DESIGN_HOME)/$(PLATFORM)/$(DESIGN_NICKNAME)/constraint.sdc
export CORE_UTILIZATION = 30
export PLACE_DENSITY_LB_ADDON = 0.20
export VERILOG_DEFINES = -DCLK_DIV=2
