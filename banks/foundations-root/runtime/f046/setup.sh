#!/usr/bin/env bash
useradd -m -s /bin/bash maya-acl
mkdir -p /opt/acl
echo sample > /opt/acl/payroll.csv
chmod 0600 /opt/acl/payroll.csv
