#!/usr/bin/env bash

COUNT=$(dunstctl count waiting)
if dunstctl is-paused | grep -q "false"; then
  echo "{ \"alt\": \"unpaused\", \"class\": \"unpaused\", \"tooltip\": \"Unpaused\" }"
else 
  echo "{ \"alt\": \"paused\", \"class\": \"paused\", \"tooltip\": \"DND enabled\n\n$COUNT waiting notifications\" }"
fi
