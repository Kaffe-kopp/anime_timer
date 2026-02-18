
#!/bin/env bash
current_epoch=$(date +%s)
target_epoch=$(date -d 'today 19:30' +%s)
sleep_seconds=$(( $target_epoch - $current_epoch ))

#echo "Starting in $sleep_seconds seconds"
printf "\033[?25l"

while [ $sleep_seconds -gt 0 ]; do

    sleep_seconds=$(( $target_epoch - $current_epoch ))
    current_epoch=$(date +%s)
    printf "\033[2K\rStarting in $sleep_seconds seconds"

    sleep 1
done

vlc --fullscreen 5/*

