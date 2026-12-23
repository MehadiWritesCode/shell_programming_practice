#!/bin/bash

read -p "Enter number of frames: " nf
read -p "Enter number of pages: " n
read -p "Enter reference string: " -a p

for ((j=0; j<nf; j++)) do
  mem[j]=-1
done

count=0

for ((i=0; i<n; i++)) do
  page=${p[i]}
  ((freq[page]++))      

  found=0
  for ((j=0; j<nf; j++)) do
    if ((mem[j]==page))
    then
      found=1
      break
    fi
  done

  if ((found==0))
  then
    min=0
    low=999999
    for ((j=0; j<nf; j++)) do
      if ((mem[j]==-1)); then min=$j; break; fi
      if ((freq[mem[j]]<low))
      then
        low=${freq[mem[j]]}
        min=$j
      fi
    done
    mem[min]=$page
    ((count++))
    echo "For $page : ${mem[*]}"
  else
    echo "For $page : No page fault!"
  fi
done

echo "Total page faults using LFU: $count"
