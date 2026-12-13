#!/bin/sh
set -eu

printf "=== SYSTEM INFORMATION ===\n"
printf "User:      %s (UID: %s)\n" "$(id -un)" "$(id -u)"
printf "Hostname:  %s\n" "$(hostname)"
printf "Kernel:    %s\n" "$(uname -r)"
printf "Timestamp: %s\n\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)"

printf "=== DISK USAGE ===\n"
df -h
printf "\n"

printf "=== MEMORY USAGE ===\n"
free -h
printf "\n"

printf "=== DOCKER STATUS ===\n"
if command -v docker >/dev/null 2>&1; then
    if docker info >/dev/null 2>&1; then
        printf "Docker:    Running\n"
    else
        printf "Docker:    Installed, but daemon is not running\n"
    fi
else
    printf "Docker:    Not installed\n"
fi
