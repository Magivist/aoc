#!/usr/bin/env bash

# ID range as input
#   e.g   55-108
#   -->   range {55..108}
# if x = 12121212 -> true
#
# for x in array
#   if x == x+1 == x+2 ... --> true
#   if x != x+1
#     if array % len(x+(x+1)) --> true

declare -a range_start range_end

SUM=0

# readarray -d "," -t ids < "./input.txt"
readarray -t ids <<< "110-112"
# printf '%s\n' "${ids[@]}"

for (( i = 0; i < "${#ids[@]}"; i++ )); do

  start="${ids[$i]%-*}"
  end="${ids[$i]#*-}" 

  for (( j = $start; j < $end; j++ )); do
    # printf '%s\n' "$j"
    
    for (( k = 0; k < "${#j}"; k++)); do 
      printf '%s\n' "${j:$k:1}"
      # if j[k] is j[k+1] and k < #j/2 -> proceed
      # if j[k] is not j[k+1] -> m = j[k]+(j[k+1])
    done
  done

  # printf '%s\n' "start: $start"
  # printf '%s\n\n' "end: $end"

done

printf '%s\n' "$SUM"

