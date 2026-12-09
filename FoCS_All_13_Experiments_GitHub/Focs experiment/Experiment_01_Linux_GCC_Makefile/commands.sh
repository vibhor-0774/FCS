#!/bin/bash
# Experiment 1: Linux verification, GCC compilation stages, Timestamping & Makefile

lsb_release -a
uname -r
cat /etc/os-release | head -4
df -h /
free -h

# Environment customization
echo "alias ll='ls -alF'" >> ~/.bashrc
export PATH=$PATH:$HOME/bin

# GCC compilation stages
gcc --version
gcc File1.c
./a.out
gcc -Wall -o hello File1.c
gcc -E File1.c -o File1.i
gcc -S File1.c -o File1.s
gcc -c File1.c -o File1.o
./hello

# Time stamping
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# Makefile automation
make clean
make
make run
