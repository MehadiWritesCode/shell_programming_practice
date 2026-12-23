#!/bin/bash
read -p "Number of processes: " n
for ((i=0; i<n; i++)); do
  read -p "P$((i+1)) burst time: " bt[i]
  rem[i]=${bt[i]}
done
read -p "Time quantum: " q
time=0; finished=0
while ((finished<n)); do
  for ((i=0; i<n; i++)); do
    if ((rem[i]>0)); then
      if ((rem[i]>q)); then
        time=$((time+q)); rem[i]=$((rem[i]-q))
      else
        time=$((time+rem[i])); rem[i]=0; tat[i]=$time; ((finished++))
      fi
    fi
  done
done
echo -e "Process\tBT\tWT\tTAT"
for ((i=0; i<n; i++)); do
  echo -e "P$((i+1))\t${bt[i]}\t$((tat[i]-bt[i]))\t${tat[i]}"
done
