#!/bin/bash
# OUT-DISPLAY.SH
SINK=$(pactl get-default-sink)

CURRENT=$(pactl list sinks | awk '/^Sink #/{s=$0} /Name:/{n=$2} /Active Port:/{if(n=="'$(pactl get-default-sink)'") print $3}')

PORT1="analog-output-lineout"
PORT2="analog-output-headphones"

if [ "$CURRENT" = "$PORT1" ]; then
    echo "󰓃 SPK"
else
    echo "  HPH"
fi
