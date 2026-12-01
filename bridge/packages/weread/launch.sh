#!/bin/sh

LOG=/mnt/us/weread/kpm-launch.log
FAIL=/mnt/us/weread/KPM_LAUNCH_FAILED
OK=/mnt/us/weread/KPM_MNTUS_EXEC_OK
START=/mnt/us/weread/start.sh

rm -f "$FAIL" "$OK"

{
    echo "MicroRead KT7 KPM launcher v1"
    date
    echo "identity:"
    id
    echo "before:"
    grep ' /mnt/us ' /proc/mounts

    if [ ! -f "$START" ]; then
        echo "missing: $START"
        : >"$FAIL"
        exit 10
    fi

    /bin/mount -o exec /mnt/us
    mount_rc=$?
    echo "mount_exec_rc=$mount_rc"
    echo "after:"
    grep ' /mnt/us ' /proc/mounts

    if [ "$mount_rc" -ne 0 ]; then
        : >"$FAIL"
        exit "$mount_rc"
    fi

    : >"$OK"
    chmod 755 /mnt/us/weread/bin/kindlehf/* 2>/dev/null
    chmod 755 /mnt/us/weread/bin/kindlepw2/* 2>/dev/null

    WR_LAUNCH_ORIGIN=kpm
    export WR_LAUNCH_ORIGIN
    /bin/sh "$START"
    app_rc=$?
    echo "microread_exit_rc=$app_rc"
    exit "$app_rc"
} >>"$LOG" 2>&1
