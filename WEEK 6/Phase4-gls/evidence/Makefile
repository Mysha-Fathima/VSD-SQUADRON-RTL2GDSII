.RECIPEPREFIX = >
PDKV    = $(PDK_ROOT)/sky130A/libs.ref/sky130_fd_sc_hd/verilog
RTL     = ../../Phase1-block-selection/evidence/clock_div.v
NETLIST = ../../Phase3-implementation-outputs/evidence/netlists/6_final.v

rtl:
> iverilog -g2012 "-DCLK_DIV=3'b010" -o rtl.vvp tb.v $(RTL)
> vvp rtl.vvp | tee rtl_run.log | grep Monitor

gls:
> iverilog -g2012 -DFUNCTIONAL "-DUNIT_DELAY=#1" -o gl.vvp tb.v $(NETLIST) $(PDKV)/primitives.v $(PDKV)/sky130_fd_sc_hd.v
> vvp gl.vvp | tee gl_run.log | grep Monitor

clean:
> rm -f *.vvp clock_div.vcd
