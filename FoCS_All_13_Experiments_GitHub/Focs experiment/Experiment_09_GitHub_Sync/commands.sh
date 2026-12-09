#!/bin/bash
# Experiment 9: GitHub Repository & Synchronising Local and Remote

git config --global user.name "Nikhil"
git config --global user.email "nikhil@example.com"
mkdir focs-lab && cd focs-lab && git init -b main
echo '# FoCS Lab' > README.md
git add . && git commit -m "Initial commit"

git remote add origin https://github.com/Nikhil/focs-lab.git
git remote -v
git push -u origin main

git add hello.c && git commit -m "Add hello.c"
git push
git branch
git log --oneline

# Cloning & Pulling
cd ..
git clone https://github.com/Nikhil/focs-lab.git focs-lab-clone
cd focs-lab-clone
echo 'Edited from the cloned copy' >> README.md
git commit -am "Edit README in clone"
git push

cd ../focs-lab
git fetch
git status
git pull
cat README.md
git log --oneline
