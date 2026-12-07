#!/bin/sh
# apply-scale.sh — 读取 hidpi.conf，自动或手动应用 HiDPI 缩放
# 支持 AUTO 模式：从 X server 实际 DPI 推算缩放比（xrdp 会传客户端 DPI）

CONF="$HOME/.config/chadwm/hidpi.conf"

# 读取配置，默认 AUTO
SCALE=AUTO
[ -f "$CONF" ] && SCALE=$(grep -E '^SCALE=' "$CONF" | tail -1 | cut -d= -f2 | tr -d ' ')

# ── AUTO 模式：检测 X server 实际 DPI ───────────────────────────
if [ "$SCALE" = "AUTO" ]; then
    # xdpyinfo 读取 X server DPI（xrdp 会把客户端 DPI 传给 Xorg）
    ACTUAL_DPI=$(xdpyinfo 2>/dev/null | awk '/resolution:/{gsub(/x.*/, "", $2); print $2; exit}')
    ACTUAL_DPI=${ACTUAL_DPI:-96}

    if [ "$ACTUAL_DPI" -ge 168 ] 2>/dev/null; then
        SCALE=2
    elif [ "$ACTUAL_DPI" -ge 120 ] 2>/dev/null; then
        SCALE=1.5
    else
        SCALE=1
    fi
    echo "HiDPI AUTO: detected DPI=${ACTUAL_DPI} → SCALE=${SCALE}" >> "$HOME/.xsession-errors"
fi

# ── 根据 SCALE 计算各参数 ────────────────────────────────────────
case "$SCALE" in
    2)
        DPI=192
        GDK_SCALE=2
        GDK_DPI_SCALE=1
        QT_SCALE=2
        CURSOR_SIZE=48
        XTERM_SIZE=22
        ;;
    1.5)
        DPI=144
        # GTK 不支持分数缩放：GDK_SCALE=2 + GDK_DPI_SCALE=0.75 = 实际 1.5x
        GDK_SCALE=2
        GDK_DPI_SCALE=0.75
        QT_SCALE=1.5
        CURSOR_SIZE=36
        XTERM_SIZE=17
        ;;
    *)
        SCALE=1
        DPI=96
        GDK_SCALE=1
        GDK_DPI_SCALE=1
        QT_SCALE=1
        CURSOR_SIZE=24
        XTERM_SIZE=11
        ;;
esac

# ── 1. Xft DPI + 光标 + xterm 字体大小 ──────────────────────────
xrdb -merge - << EOF
Xft.dpi:            $DPI
Xft.autohint:       0
Xft.lcdfilter:      lcddefault
Xft.hintstyle:      hintfull
Xft.hinting:        1
Xft.antialias:      1
Xft.rgba:           rgb
Xcursor.size:       $CURSOR_SIZE
XTerm*faceSize:     $XTERM_SIZE
EOF

# ── 2. 导出环境变量（本次会话所有子进程继承）────────────────────
export GDK_SCALE=$GDK_SCALE
export GDK_DPI_SCALE=$GDK_DPI_SCALE
export QT_SCALE_FACTOR=$QT_SCALE
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export QT_FONT_DPI=$DPI
export XCURSOR_SIZE=$CURSOR_SIZE

# ── 3. 写入环境文件供独立启动的程序读取 ─────────────────────────
cat > "$HOME/.xsession-env" << EOF
export GDK_SCALE=$GDK_SCALE
export GDK_DPI_SCALE=$GDK_DPI_SCALE
export QT_SCALE_FACTOR=$QT_SCALE
export QT_AUTO_SCREEN_SCALE_FACTOR=1
export QT_FONT_DPI=$DPI
export XCURSOR_SIZE=$CURSOR_SIZE
EOF

echo "HiDPI applied: SCALE=${SCALE}  DPI=${DPI}  GDK_SCALE=${GDK_SCALE}  CURSOR=${CURSOR_SIZE}" >> "$HOME/.xsession-errors"
