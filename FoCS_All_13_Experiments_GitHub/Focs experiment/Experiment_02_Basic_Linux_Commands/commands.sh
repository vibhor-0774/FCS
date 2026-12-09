#!/bin/bash
# Experiment 2: Navigation, File Manipulation, Viewing & Locating Commands

# Navigation
ls
ls -l
ls -a
ls -lh
ls -lt
ls -R
cd docs
pwd
cd ..

# File Manipulation
cp notes.txt notes_backup.txt
mv data.csv docs/marks.csv
rm notes_backup.txt
rm -i report.txt

# Viewing Files
cat notes.txt
cat -n data.csv
head -n 3 report.txt
tail -n 2 report.txt
more notes.txt
less report.txt

# Locating Commands
whereis ls
whereis gcc
whatis ls
whatis cp mv rm cat
which gcc
ls --help | head -n 8
