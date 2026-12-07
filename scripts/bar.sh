#!/bin/dash

# load colors
. ~/.config/chadwm/scripts/bar_themes/tundra

cpu() {
  cpu_val=$(grep -o "^[^ ]*" /proc/loadavg)
  printf "^c$black^ ^b$green^ CPU"
  printf "^c$white^ ^b$grey^ $cpu_val ^b$black^"
}

mem() {
  printf "^c$red^^b$black^ ^c$red^$(free -h | awk '/^Mem/ { print $3 }' | sed s/i//g) "
}

wlan() {
  case "$(cat /sys/class/net/wl*/operstate 2>/dev/null)" in
  up)   printf "^c$black^ ^b$blue^ 󰤨 ^d^%s" "^c$blue^ Up" ;;
  down) printf "^c$black^ ^b$blue^ 󰤭 ^d^%s" "^c$blue^ Off" ;;
  esac
}

clock() {
  printf "^c$black^ ^b$darkblue^ 󱑆 "
  printf "^c$black^^b$blue^ $(date '+%H:%M:%S') "
}

while true; do
  xsetroot -name "$(cpu) $(mem) $(wlan) $(clock)"
  sleep 1
done
