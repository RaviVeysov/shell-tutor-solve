#!/bin/bash

printf '%030d\n' 0 | tr '0' '='
printf 'Hello from %s!\n' "$USER"
printf '%030d\n' 0 | tr '0' '='
