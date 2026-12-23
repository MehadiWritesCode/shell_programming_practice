#!/bin/bash

read -p "Enter the memory available (in bytes) - " memory_size

i=0
available=$memory_size
allocated=0

while true
do
read -p  "Enter the memory required for process $((i+1)): " "process[$i]"


if ((process[i] > available))
then
   echo "Memory if Full"
   unset process[$i]
   break
fi

   echo "Memory is allocated for process $((i+1))"
   available=$((available-process[i]))
   allocated=$((allocated+process[i]))
   ((i++))

if (( available == 0))
then
echo "Memory if Full"
break
fi

read -p "Do you want to continue (y/n): " res

if [ "$res" = "y" ] && ((available > 0 ))
then
   continue
else
   break
fi

done

echo "PROCESS ---------------- MEMORY-ALLOCATED"

len=${#process[*]}
for ((j=0; j<len; j++)) do
echo "$((j+1))      ---------------- ${process[j]}"
done

echo "Total memory allocated: $((allocated))"
echo "Total External Fragmentation: $((memory_size-allocated))"
