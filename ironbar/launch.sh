#!/bin/bash
pkill -x waybar 2>/dev/null
pkill -x ironbar 2>/dev/null
sleep 0.3
exec ironbar
