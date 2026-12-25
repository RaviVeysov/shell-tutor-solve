#!/usr/bin/env bash

case "$1" in
    stop)
        echo "Service stopped."
        ;;
    restart)
        echo "Service stopped."
        ;&
    start)
        echo "Service started."
        ;;
    status)
        echo "Service is running."
        ;;
    *)
        echo "usage: task-1.sh {start|stop|restart|status}" >&2
        exit 2
        ;;
esac