#!/bin/bash

read -p "Enter the total memory available (in Bytes) -- " memory_size
read -p "Enter the block size (in bytes) -- " block_size
echo
read -p "Enter the number of process -- " num_process

for ((i=0; i<num_process;i++)) do
read -p "Enter memory required for process  $((i+1)) (in bytes) -- " process[$i]
done

total_block=$((memory_size/block_size))
echo "Total number of blocks: ${total_block}"

for ((i=0; i<total_block; i++)) do
  block[$i]=0
done

available_block=$total_block
total_if=0

echo -e "PROCESS \t\t MEMORY REQUIRED \t ALLOCATED \t\t INTERNAL FRAGMENTATION"

for ((i=0; i<num_process; i++)) do

allocated=0

if ((available_block==0))
then
echo "Memory is Full, Remaining Processes cannot be accommodated"
break
fi

for ((j=0; j<total_block; j++)) do

if((process[$i] <= block_size && block[j] == 0))
then
   block[$j]=1
   echo -e "$((i+1)) \t\t ${process[$i]} \t YES \t\t $((block_size-process[i]))"
   allocated=1
   total_if=$((total_if+block_size-process[i]))
   ((available_block--))
   break
fi
done

if ((allocated==0))
then
echo -e "$((i+1)) \t\t ${process[$i]} \t NO \t\t ---"
fi
done

echo "Total Internal Fragmentation: $total_if"
echo "Total External Fragmentation: $((memory_size % block_size))"
