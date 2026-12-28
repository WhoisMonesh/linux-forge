#!/usr/bin/env bash
useradd -m -s /bin/bash qa-acl
mkdir -p /opt/acl
echo sample > /opt/acl/testplan.md
chmod 0600 /opt/acl/testplan.md
