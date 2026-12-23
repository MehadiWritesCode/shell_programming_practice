#!/bin/bash
read -p "Number of processes: " n
for ((i=0; i<n; i++)); do
  id[i]=$((i+1))
  read -p "P$((i+1)) burst time: " bt[i]
  read -p "P$((i+1)) priority: " pr[i]
done
for ((i=0; i<n-1; i++)); do
  for ((j=0; j<n-i-1; j++)); do
    if ((pr[j]>pr[j+1] || (pr[j]==pr[j+1] && bt[j]>bt[j+1]))); then
      t=${id[j]}; id[j]=${id[j+1]}; id[j+1]=$t
      t=${bt[j]}; bt[j]=${bt[j+1]}; bt[j+1]=$t
      t=${pr[j]}; pr[j]=${pr[j+1]}; pr[j+1]=$t
    fi
  done
done
time=0; twt=0; ttat=0
echo -e "Process\tBT\tPriority\tWT\tTAT"
for ((i=0; i<n; i++)); do
  wt=$time; tat=$((wt+bt[i]))
  echo -e "P${id[i]}\t${bt[i]}\t${pr[i]}\t\t$wt\t$tat"
  time=$tat; twt=$((twt+wt)); ttat=$((ttat+tat))
done
echo "Average WT: $(echo "scale=2; $twt/$n" | bc)"
echo "Average TAT: $(echo "scale=2; $ttat/$n" | bc)"
