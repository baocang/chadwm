#!/bin/dash

# ^c$var^ = fg color
# ^b$var^ = bg color

interval=0

# load colors
. ~/.config/chadwm/scripts/bar_themes/tundra

cpu() {
  cpu_val=$(grep -o "^[^ ]*" /proc/loadavg)

  printf "^c$black^ ^b$green^ CPU"
  printf "^c$white^ ^b$grey^ $cpu_val ^b$black^"
}

pkg_updates() {
  updates=$({ timeout 20 apt list --upgradable 2>/dev/null | grep -c upgradable || true; })

  if [ -z "$updates" ] || [ "$updates" = "0" ]; then
    printf "^c$green^ ✓ current"
  else
    printf "^c$white^ ↑ $updates upd"
  fi
}

battery() {
  val="$(cat /sys/class/power_supply/BAT1/capacity)"
  printf "^c$black^ ^b$red^ BAT"
  printf "^c$white^ ^b$grey^ $val ^b$black^"

}

brightness() {
  printf "^c$red^   "
  printf "^c$red^%.0f\n" $(cat /sys/class/backlight/*/brightness)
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
  printf "^c$black^^b$blue^ $(date '+%H:%M') "
}

while true; do

  [ $interval = 0 ] || [ $(($interval % 3600)) = 0 ] && updates=$(pkg_updates)
  interval=$((interval + 1))

  sleep 1 && xsetroot -name "$updates $(cpu) $(mem) $(wlan) $(clock)"
done
