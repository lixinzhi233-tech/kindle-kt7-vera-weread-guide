#!/bin/sh

# KT7 rootless bridge: use the same KPM wrapper that already completed
# a repository update successfully on this device.
LOG=/mnt/us/weread/emergency-kpm-bridge.log
KPM_WRAPPER=/var/local/kmc/sbin/kpm.sh

{
    echo "MicroRead KT7 emergency-to-KPM bridge v3"
    date 2>/dev/null

    if [ ! -x "$KPM_WRAPPER" ]; then
        echo "missing executable: $KPM_WRAPPER"
        : >/mnt/us/weread/KPM_WRAPPER_MISSING
        exit 127
    fi

    "$KPM_WRAPPER" launch weread
    rc=$?
    echo "kpm_launch_rc=$rc"
    exit "$rc"
} >>"$LOG" 2>&1
