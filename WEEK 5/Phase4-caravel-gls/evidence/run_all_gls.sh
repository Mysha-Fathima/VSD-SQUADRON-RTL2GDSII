source ~/work/gls_env.sh
D=$DESIGNS/caravel_mgmt_soc_litex/verilog/dv
OUT=~/work/gls_logs; mkdir -p $OUT
for kind in tests-caravel tests-standalone; do
  for t in $(ls $D/$kind); do
    [ -f $D/$kind/$t/Makefile ] || continue
    case "$kind/$t" in tests-standalone/pass_thru|tests-caravel/pass_thru) continue;; esac
    cd $D/$kind/$t
    make clean >/dev/null 2>&1
    timeout 900 make SIM=GL GCC_PREFIX=riscv64-unknown-elf > $OUT/${kind}_$t.txt 2>&1
    R=$(grep -E "Monitor:.*(Passed|Timeout|Failed)|Timeout|TIMEOUT" $OUT/${kind}_$t.txt | head -1)
    echo "$kind | $t | ${R:-NO RESULT}" | tee -a $OUT/summary.txt
  done
done
