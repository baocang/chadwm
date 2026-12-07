#!/bin/sh

xrdb -merge ~/.Xresources                                          # 加载终端颜色
gsettings set org.gnome.desktop.interface gtk-theme 'Adwaita-dark' # GTK 深色
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

# 设置分辨率（1920x1200，失败则自动检测第一个输出接口）
xrandr -s 1920x1200 2>/dev/null || \
xrandr --output $(xrandr | grep " connected" | head -1 | cut -d" " -f1) \
         --mode 1920x1200 2>/dev/null &

feh --bg-fill ~/.local/share/chadwm/wall/gruv.png &               # 壁纸
xset r rate 200 50 &                                               # 按键重复速率

# Fix Super key over xRDP by remapping CapsLock to Super
# (xRDP doesn't forward Windows key properly)
~/.config/chadwm/scripts/remap-super.sh &
# install rofi "Desktop Preferences" override (opens display settings)
mkdir -p ~/.local/share/applications
if [ -f ~/.config/chadwm/scripts/pcmanfm-desktop-pref.desktop ]; then
  cp -f ~/.config/chadwm/scripts/pcmanfm-desktop-pref.desktop ~/.local/share/applications/
fi

picom &                                                            # 合成器
dash ~/.config/chadwm/scripts/bar.sh &                            # 状态栏
while type chadwm >/dev/null; do chadwm && continue || break; done
