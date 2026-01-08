#!/bin/bash

while true; do
  if pgrep sshd >/dev/null; then
    caffeinate -is -w $(pgrep sshd | head -n1)
  fi
  sleep 30
done
