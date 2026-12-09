#!/bin/bash
# Experiment 3: Directory-oriented Commands (cd, pwd, mkdir, rmdir)

pwd
mkdir Lab3
cd Lab3
mkdir Project1 Project2
mkdir -v Reports
mkdir -p Project1/src/utils
mkdir -m 700 Private
ls -l

# Navigating directory tree
tree
cd Project1/src
pwd
cd ../..
pwd
cd -
cd ~
pwd

# Removing directories
cd ~/FoCS/Lab3
rmdir Reports
rmdir -v Private
rmdir -p Project1/src/utils
rm -r Project2

# Absolute & Relative Paths
mkdir -p Sem1/Linux/{Notes,Programs} Sem1/GCC
cd Sem1/Linux/Programs
pwd
cd /usr
pwd
ls
cd /home/Nikhil/FoCS/Lab3 && tree Sem1
