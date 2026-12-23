#!/bin/bash

read -p "Enter the number of pages: " pages
echo "Enter the pages:"
for ((i=0; i<pages; i++)) do
  read f[i]
done

read -p "Enter the number of frames: " frames

for ((i=0; i<frames; i++)) do
  mem[i]=-1          
done

count=0
idx=0                

for ((i=0; i<pages; i++)) do
  found=0

  for ((j=0; j<frames; j++)) do
    if ((mem[j] == f[i]))
    then
      found=1
      break
    fi
  done

  if ((found == 0))
  then
    mem[idx]=${f[i]}
    idx=$(((idx+1) % frames))
    ((count++))
    echo "${mem[*]}    Page Fault No: $count"
  else
    echo "${mem[*]}"
  fi
done

echo "Total Page Faults using FIFO: $count"
