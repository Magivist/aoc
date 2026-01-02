#!/usr/bin/env bash

# ID range as input
#   e.g   55-108
#   -->   range {55..108}
# If range[i] % 2 == 0
#    curr_range = ${#range[i]}/2 --> length of range
#    ${range:0:curr_range} == ${range:curr_range:} 

# IFS="," mapfile -t ids < "./input.txt"
declare -a range_start range_end

SUM=0

readarray -d "," -t ids < "./input.txt"
# readarray -t ids <<< "10-35"
# printf '%s\n' "${ids[@]}"

for (( i = 0; i < "${#ids[@]}"; i++)); do
  start="${ids[$i]%-*}"
  end="${ids[$i]#*-}" 
  
  for (( j = $start; j < $end; j++)); do
    if (( "${#j}" % 2 == 0 )); then
      range_len="${#j}"
      range_half=0
      (( range_half = range_len / 2 ))
      # printf '%s\n' "$j: ${j:0:$range_half} <> ${j:$range_half}"
      if [[ "${j:0:$range_half}" == "${j:$range_half}" ]]; then
        # printf '%s\n' "$j"
        (( SUM += "$j" ))
      fi
    fi
  done
done

printf '%s\n' "$SUM"

# while IFS="-" read -r key value; do
#   printf '%s\n' "$key <> $value"
# done <<< "${ids[@]}"


