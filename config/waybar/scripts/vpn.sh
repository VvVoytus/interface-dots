#!/bin/env bash

vpn_status() {
  protonvpn status
}

vpn_status_line() {
  echo "$(echo "$1" | grep "$2")"
}

vpn_connected() {
  if echo "$1" | grep -q "Status: Connected"; then echo "1"; else echo "0"; fi
}

vpn_listen() {
  local STATUS=$(vpn_status)
  local CONNECTED=$(vpn_connected "$STATUS")
  local RET=""

  if (("$CONNECTED" == 1)); then
    local SERVER=$(vpn_status_line "$STATUS" "^Server:.*$")
    local PROTOCOL=$(vpn_status_line "$STATUS" "^Protocol:.*$")
    RET="{ \"alt\": \"on\", \"class\": \"on\", \"tooltip\": \"$SERVER\n$PROTOCOL\" }"
  else
    RET="{ \"alt\": \"off\", \"class\": \"off\", \"tooltip\": \"VPN Disconnected\" }"
  fi

  echo "$RET"
}

vpn_toggle() {
  local CONNECTED=$(vpn_connected "$(vpn_status)")

  if (("$CONNECTED" == 1)); then
    protonvpn disconnect
  else
    protonvpn connect
  fi
}

case $1 in
toggle)
  vpn_toggle
  ;;
listen)
  vpn_listen
  ;;
*)
  printf "Please supply an option\nvpn <option>\nOptions can be either 'toggle' or 'listen'\n"
  ;;
esac
