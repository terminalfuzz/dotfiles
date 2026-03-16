#!/bin/bash

MODE="$1"
temperature=$(hyprctl hyprsunset temperature)

if [ "$MODE" == "up" ]; then
  temperature=$((temperature + 500))
elif [ "$MODE" == "down" ]; then
  temperature=$((temperature - 500))
else
  if [[ $temperature == 6500 ]]; then
    temperature=3500
  else
    temperature=6500
  fi
fi

hyprctl hyprsunset temperature "$temperature"
echo $temperature
