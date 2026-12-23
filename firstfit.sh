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
  for ((j=0; j<nb; j++)) do
    if ((used[j]==0 && b[j]>=p[i]))
    then
      used[j]=1
      echo -e "$((i+1))\t${p[i]}\t$((j+1))\t${b[j]}\t\t$((b[j]-p[i]))"
      break
    fi
  done

  if ((j==nb))
  then
    echo -e "$((i+1))\t${p[i]}\tNot allocated"
  fi
done
