#!/bin/bash
# Experiment 10: Cloud Computing (IaaS, PaaS, SaaS)

# IaaS Resource Inspection
nproc
lscpu | grep -E 'Model name|^CPU\(s\)|Hypervisor|Virtualization type'
free -h
df -h /
uname -srm

# PaaS & SaaS Web Service Demo
python3 app.py &
sleep 1
curl -s http://127.0.0.1:8000/api/students
echo ""
curl -s http://127.0.0.1:8000/
echo ""
curl -s -D - -o /dev/null http://127.0.0.1:8000/ | head -n 3
