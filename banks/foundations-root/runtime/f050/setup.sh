#!/usr/bin/env bash
useradd -m -s /bin/bash sec-acl
mkdir -p /opt/acl
echo sample > /opt/acl/findings.json
chmod 0600 /opt/acl/findings.json
