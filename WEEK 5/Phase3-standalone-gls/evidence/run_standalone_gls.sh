source ~/work/gls_env.sh
D=$DESIGNS/caravel_mgmt_soc_litex/verilog/dv/tests-standalone
OUT=~/work/gls_logs; rm -f $OUT/standalone_summary.txt
for t in gpio_mgmt mem uart spi_master timer irq debug; do
  case $t in timer|irq|debug) T=900;; *) T=2400;; esac
  cd $D/$t; make clean >/dev/null 2>&1
  timeout $T make SIM=GL GCC_PREFIX=riscv64-unknown-elf > $OUT/tests-standalone_$t.txt 2>&1
  R=$(grep -iE "Monitor:.*(passed|failed|timeout)|error" $OUT/tests-standalone_$t.txt | head -1)
  echo "standalone | $t | ${R:-NO RESULT after $T s}" >> $OUT/standalone_summary.txt
done
echo DONE >> $OUT/standalone_summary.txt
