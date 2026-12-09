#!/bin/bash
# Experiment 7: Fundamental Git Operations

git --version
git config --global user.name "Nikhil"
git config --global user.email "nikhil@example.com"
git config --global init.defaultBranch main
git config --list

mkdir focs-project && cd focs-project
git init

echo '# FoCS Project' > README.md
git status
git add README.md
git commit -m "Add README file"

git add hello.c && git commit -m "Add hello.c program"
echo 'Practical file of Fundamentals of Computer Science' >> README.md
git diff
git commit -am "Update README description"

git log
git log --oneline
git show --stat HEAD
git status
