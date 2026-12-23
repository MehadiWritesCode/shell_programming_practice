#!/bin/bash

read -p "Enter the number of blocks: " nb
for ((j=0; j<nb; j++)) do
  read -p "Block $((j+1)) size: " b[j]
  used[j]=0
done

read -p "Enter the number of processes: " np
for ((i=0; i<np; i++)) do
  read -p "Process $((i+1)) size: " p[i]
done

echo -e "Process\tSize\tBlock\tBlockSize\tFrag"

for ((i=0; i<np; i++)) do
  worst=-1

  for ((j=0; j<nb; j++)) do
    if ((used[j]==0 && b[j]>=p[i]))
    then
      if ((worst==-1 || b[j]>b[worst]))
      then
        worst=$j
      fi
    fi
  done

  if ((worst != -1))
  then
    used[worst]=1
    echo -e "$((i+1))\t${p[i]}\t$((worst+1))\t${b[worst]}\t\t$((b[worst]-p[i]))"
  else
    echo -e "$((i+1))\t${p[i]}\tNot allocated"
  fi
done
