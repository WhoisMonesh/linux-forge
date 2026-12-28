#!/usr/bin/env bash
useradd -m -s /bin/bash sre-acl
mkdir -p /opt/acl
echo sample > /opt/acl/runbook.md
chmod 0600 /opt/acl/runbook.md
