#!/bin/env bash
current_epoch=$(date +%s)
countdown_start=$(date -d 'today 19:00' +%s)
skip_time=$(( $current_epoch - $countdown_start ))

vlc --fullscreen --start-time="$skip_time" countdown.mp4 5/*
