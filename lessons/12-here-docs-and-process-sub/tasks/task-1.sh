#!/usr/bin/env bash

cat <<EOF > out.conf
# generated for $USER on $(hostname)
listen = 0.0.0.0:8080
log_level = info
EOF

cat out.conf