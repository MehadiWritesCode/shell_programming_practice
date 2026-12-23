#!/bin/bash

read -p "Enter the number of blocks: " block

for ((i=0; i<block; i++)) do
read -p "Block $((i+1)) size: " b[$i]
used[$i]=0
id[$i]=$i
done

read -p "Enter number of process: " process
for((i=0; i<process; i++)) do
read -p "Process $((i+1)) size: " p[$i]
done

echo -e "Process \t\t Size \t\t Block \t\t Block Size \t\t Frag"

for((i=0; i<block-1; i++)) do

for((j=0; j<block-i-1; j++)) do

if (( b[j+1] < b[j]))
then
   temp=${b[$j]}
   b[$j]=${b[$j+1]}
   b[$j+1]=$temp

   temp=${id[$j]}
   id[$j]=${id[j+1]}
   id[$j+1]=$temp
fi
done
done


for ((i=0; i<process; i++)) do
for ((j=0; j<block; j++)) do

if ((p[i] <= b[$j] && used[j]==0)) 
then
   echo -e "$((i+1))\t\t\t ${p[$i]}\t\t\t$((id[$j]+1))\t\t\t${b[j]}\t\t\t$((b[j]-p[i]))"
   used[$j]=1
   break
fi

done

done
