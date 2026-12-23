#!/bin/bash
here=$(dirname "$(readlink -f "$0")")
cd ${SIM:-/headless/.xschem/simulations}
colors="set color0=white
set color1=black
set color2=red
set color3=blue
set color4=darkorange
set color5=purple"
if [ "$1" = green ]; then            # wrong bits for each of the 32 settings
  w=$(python3 "$here/check_sweep.py" | awk '/^setting/ && /wrong/ {print $3}' | tr '\n' ' ')
  cat > green.spice <<X
* green zone
V1 1 0 1
R1 1 0 1
.control
op
$colors
compose setting start=0 stop=31 step=1
compose wrong values $w
plot wrong vs setting pointplot xlimit 0 32 ylimit 0 20 title 'Wrong bits at each delay setting' xlabel 'delay setting' ylabel 'wrong bits'
.endc
.end
X
  ngspice green.spice
else                                 # tick too early, in the middle, too late
  { sed '/^ *\.control/,/^ *\.endc/d; /^ *\.end *$/d' sweep_tb.spice
    echo ".control"; echo "$colors"
    for c in 2 ${1:-15} 30; do
      for k in 0 1 2 3 4; do echo "alter vs$k dc = $(( (c >> k & 1) * 18 ))e-1"; done
      echo "tran 5p 14n"
    done
    echo "plot tran2.v(rx)+6 tran1.v(clk)+4 tran2.v(clk)+2 tran3.v(clk) xlimit 8.5n 12.5n title 'Clock tick: too early, middle, too late' ylabel 'V, offset 2 V each'"
    echo ".endc"; echo ".end"; } > ticks.spice
  ngspice ticks.spice
fi
