#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/sync-wrap
chmod 4755 /opt/suid-audit/sync-wrap
