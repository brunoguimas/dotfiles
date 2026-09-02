#!/bin/bash

MAX=40

get_media() {
    for player in $(playerctl -l 2>/dev/null); do
        status=$(playerctl -p "$player" status 2>/dev/null)

        [ "$status" = "Playing" ] || continue

        case "$player" in
            spotify)
                artist=$(playerctl -p "$player" metadata artist 2>/dev/null)
                title=$(playerctl -p "$player" metadata title 2>/dev/null)
                echo "󰓇 $artist - $title"
                return
                ;;

            firefox*)
                url=$(playerctl -p "$player" metadata xesam:url 2>/dev/null)

                case "$url" in
                    https://music.youtube.com/*)
                        artist=$(playerctl -p "$player" metadata artist 2>/dev/null)
                        title=$(playerctl -p "$player" metadata title 2>/dev/null)
                        echo "󰗃  $artist - $title"
                        return
                        ;;
                esac
                ;;
        esac
    done
}

media=$(get_media)

[ -z "$media" ] && exit 0

if [ "$1" = "scroll" ]; then
    echo "$media"
else
    if [ "${#media}" -gt "$MAX" ]; then
        echo "${media:0:$((MAX - 3))}..."
    else
        echo "$media"
    fi
fi
