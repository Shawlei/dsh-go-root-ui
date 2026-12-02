#!/system/bin/sh
# 开机后拉起守护；挂了自动重启
MODDIR=${0%/*}
sleep 10
(
  while :; do
    [ -f "$MODDIR/bin/rootd.sh" ] && /system/bin/sh "$MODDIR/bin/rootd.sh" >/dev/null 2>&1
    sleep 5
  done
) &
