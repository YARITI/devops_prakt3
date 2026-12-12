#!/bin/bash
set -euo pipefail
sleep 3
echo "deb [trusted=yes] http://host.docker.internal:8081/repository/syspulse/ stable main" \
  > /etc/apt/sources.list.d/syspulse.list
apt-get update \
  -o Dir::Etc::sourcelist=sources.list.d/syspulse.list \
  -o Dir::Etc::sourceparts=- \
  -o APT::Get::List-Cleanup=0
apt-get install -y syspulse
echo "---- package info ----"
dpkg -s syspulse | grep -E '^(Package|Version|Architecture)'
echo "---- run app ----"
syspulse --version
syspulse | head -n 10 || true
