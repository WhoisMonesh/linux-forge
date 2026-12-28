#!/usr/bin/env bash
useradd -m -s /bin/bash dev-acl
mkdir -p /opt/acl
echo sample > /opt/acl/pipeline.yml
chmod 0600 /opt/acl/pipeline.yml
