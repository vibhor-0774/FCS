#!/bin/bash
# Experiment 5: Compiling & running process management programs

gcc fork1.c -o fork1 && ./fork1
gcc exec1.c -o exec1 && ./exec1
gcc wait1.c -o wait1 && ./wait1
echo $?

gcc zombie.c -o zombie
./zombie &
sleep 1; ps -o pid,ppid,stat,cmd --forest

sleep 100 &
ps -f
pstree -p
kill %1
ps -f
