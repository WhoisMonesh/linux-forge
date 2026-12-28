#!/usr/bin/env bash
useradd -m -s /bin/bash dba-acl
mkdir -p /opt/acl
echo sample > /opt/acl/schema.sql
chmod 0600 /opt/acl/schema.sql
