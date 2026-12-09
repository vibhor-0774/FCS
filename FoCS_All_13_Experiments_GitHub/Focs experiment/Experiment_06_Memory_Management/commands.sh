#!/bin/bash
# Experiment 6: Memory Management Commands & System Calls

free
free -h
free -m
head -n 8 /proc/meminfo

vmstat
vmstat 1 5
vmstat -s | head -n 8
vmstat -S M

gcc mem1.c -o mem1 && ./mem1

gcc mem2.c -o mem2
./mem2 &
ps -o pid,vsz,rss,cmd -C mem2
grep -E 'VmSize|VmRSS|VmData' /proc/$(pgrep mem2)/status
free -h
