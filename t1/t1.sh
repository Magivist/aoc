#!/usr/bin/env bash

CURRENT_VALUE=50
PASS=0

declare -a DIRECTIONS NUMBERS

mapfile -t instructions < "./input.txt"
printf '%s.' "${instructions[@]}"
for (( i = 0; i < "${#instructions[@]}"; i++ )); do

  # Initiate two arrays for the instruction parts
  DIRECTIONS[$i]="${instructions[$i]:0:1}"
  NUMBERS[$i]="${instructions[$i]:1}"

  # printf '%s\n' "${instructions[instruction]}"

  # I use two arrays to keep the readability of the code
  # using the instructions array would be sufficient
  if [[ ${DIRECTIONS[$i]} == "R" ]]; then 
    (( CURRENT_VALUE += NUMBERS[i] ))
  elif [[ ${DIRECTIONS[$i]} == "L" ]]; then
    (( CURRENT_VALUE -= NUMBERS[i] ))
  fi

  if (( CURRENT_VALUE < 0 )); then
    (( CURRENT_VALUE = (CURRENT_VALUE % 100 + 100) % 100 ))
  elif (( CURRENT_VALUE > 99 )); then
    (( CURRENT_VALUE %= 100 ))
  fi 


  if (( CURRENT_VALUE == 0 )); then
    (( PASS ++ ))
  fi
done

echo $PASS
