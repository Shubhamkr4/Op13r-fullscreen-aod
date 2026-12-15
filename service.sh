#!/system/bin/sh
# Copyright (C) 2026 Shubhamkr4
# SPDX-License-Identifier: GPL-3.0-or-later
# Keeps full-screen AOD on. Sets the flag again if SystemUI restarts.
MODDIR=${0%/*}
SVC=com.android.systemui/.keyguard.KeyguardService

until [ "$(getprop sys.boot_completed)" = "1" ]; do
  sleep 5
done

: > "$MODDIR/aod.log"
model="$(getprop ro.product.model)"
echo "model $model, build $(getprop ro.build.display.id)" >> "$MODDIR/aod.log"
if [ "$model" != "CPH2691" ]; then
  echo "not CPH2691, doing nothing" >> "$MODDIR/aod.log"
  exit 0
fi
last=""
while true; do
  pid="$(pidof com.android.systemui)"
  if [ -n "$pid" ] && [ "$pid" != "$last" ]; then
    sleep 15
    if dumpsys activity service "$SVC" debug keep_aod_on 1 2>&1 | grep -q "SERVICE $SVC"; then
      last="$pid"
      echo "$(date) flag sent, SystemUI pid $pid" >> "$MODDIR/aod.log"
    fi
  fi
  sleep 60
done
