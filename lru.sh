#!/bin/bash

read -p "Enter number of frames: " nf
read -p "Enter number of pages: " n
read -p "Enter reference string: " -a p

for ((j=0; j<nf; j++)) do
  mem[j]=-1
  last[j]=-1       
done

count=0

for ((i=0; i<n; i++)) do
  found=0
  for ((j=0; j<nf; j++)) do
    if ((mem[j]==p[i]))
    then
      found=1
      last[j]=$i
      break
    fi
  done

  if ((found==0))
  then
    min=0
    for ((j=1; j<nf; j++)) do
      if ((last[j]<last[min])); then min=$j; fi
    done
    mem[min]=${p[i]}
    last[min]=$i
    ((count++))
    echo "For ${p[i]} : ${mem[*]}"
  else
    echo "For ${p[i]} : No page fault!"
  fi
done

echo "Total page faults using LRU: $count"
