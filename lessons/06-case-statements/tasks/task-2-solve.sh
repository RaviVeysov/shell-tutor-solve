#!/usr/bin/env bash

if [ "$#" -lt 1 ]; then
    echo "usage: task-2.sh <filename>" >&2
    exit 1
fi

filename="$1"

case "$filename" in
    *.txt|*.md|*.rst)
        echo "text"
        ;;
    *.jpg|*.jpeg|*.png|*.gif)
        echo "image"
        ;;
    *.mp4|*.mkv|*.mov)
        echo "video"
        ;;
    *.tar|*.tar.gz|*.zip|*.gz)
        echo "archive"
        ;;
    *)
        echo "other"
        ;;
esac