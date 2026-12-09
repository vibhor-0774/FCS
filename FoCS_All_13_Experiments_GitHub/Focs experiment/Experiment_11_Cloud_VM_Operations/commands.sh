#!/bin/bash
# Experiment 11: Cloud-based Virtual Machine & Basic Linux Operations

hostname
lsb_release -d
nproc
lscpu | grep -E 'Model name|^CPU\(s\)|Hypervisor vendor'
free -h
df -h /
uptime

sudo apt update
sudo apt install -y tree

mkdir -p ~/cloudlab && cd ~/cloudlab
gcc hello.c -o hello
./hello
echo 'Cloud VM test file' > test.txt && cp test.txt test_copy.txt
ls -l
whoami && pwd
