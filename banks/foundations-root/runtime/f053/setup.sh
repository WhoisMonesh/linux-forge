#!/usr/bin/env bash
useradd -m -s /bin/bash fin-acl
mkdir -p /opt/acl
echo sample > /opt/acl/budget.csv
chmod 0600 /opt/acl/budget.csv
