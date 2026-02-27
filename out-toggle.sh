#!/bin/bash

# Script made for my own usage. Configure on your own accord and necessities.
# Objective is to change between two audio output ports in a same sink. 
# Function is: get default sink. Then define both port names. 
# Current will store the name of the active PORT of the DEFAULT SINK. Make sure
# to set that propperly before anything. 
# Then if the current port is equal to port 1, it will change to the second port.
# If it is not, it will change to the first port (stays the same).

SINK=$(pactl get-default-sink)

PORT1="analog-output-lineout"

PORT2="analog-output-headphones"

# prints only default sink name
CURRENT=$(pactl list sinks | awk '/^Sink #/{s=$0} /Name:/{n=$2} /Active Port:/{if(n=="'$(pactl get-default-sink)'") print $3}')

if [ "$CURRENT" = "$PORT1" ]; then
    pactl set-sink-port "$SINK" "$PORT2"
else 
    pactl set-sink-port "$SINK" "$PORT1"
fi

