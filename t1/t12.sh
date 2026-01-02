#!/usr/bin/env bash

CURRENT_VALUE=50
PASS=0

declare -a DIRECTIONS NUMBERS

mapfile -t instructions < "./input.txt"
# printf '%s.' "${instructions[@]}"
for (( i = 0; i < "${#instructions[@]}"; i++ )); do

  RESET=0
  # Initiate two arrays for the instruction parts
  DIRECTIONS[$i]="${instructions[$i]:0:1}"
  NUMBERS[$i]="${instructions[$i]:1}"

  printf '#### %s\n' "${instructions[i]}"

  if (( CURRENT_VALUE == 0 )); then
    RESET=1
  fi
  # I use two arrays to keep the readability of the code
  # using the instructions array would be sufficient
  if [[ ${DIRECTIONS[$i]} == "R" ]]; then 
    (( CURRENT_VALUE += NUMBERS[i] ))
  elif [[ ${DIRECTIONS[$i]} == "L" ]]; then
    (( CURRENT_VALUE -= NUMBERS[i] ))
  fi

  if (( CURRENT_VALUE == 0 )); then
    (( PASS ++ ))
    RESET=0
    echo "click"
  elif (( CURRENT_VALUE < -100 )); then
    while (( CURRENT_VALUE < 0 )); do
      (( CURRENT_VALUE = (CURRENT_VALUE + 100) ))
      (( PASS++ ))
      echo "click"
    done
  elif (( CURRENT_VALUE < 0 )); then
    if (( RESET == 1 )); then
      RESET=0
      (( CURRENT_VALUE = (CURRENT_VALUE % 100 + 100) % 100 ))
      continue
    fi

    (( CURRENT_VALUE = (CURRENT_VALUE % 100 + 100) % 100 ))
    (( PASS++ ))
    echo "click"
  elif (( CURRENT_VALUE > 99 )); then
    while (( CURRENT_VALUE > 99 )); do
      (( CURRENT_VALUE = (CURRENT_VALUE - 100) ))
      (( PASS++ ))
      echo "click"
    done
  fi

  echo $CURRENT_VALUE
done

echo $PASS
