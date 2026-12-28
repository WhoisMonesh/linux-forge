#!/usr/bin/env bash
useradd -m -s /bin/bash ops-acl
mkdir -p /opt/acl
echo sample > /opt/acl/inventory.ini
chmod 0600 /opt/acl/inventory.ini
