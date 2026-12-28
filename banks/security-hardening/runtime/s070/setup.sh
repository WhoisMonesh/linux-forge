#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/rpc-wrap
chmod 4755 /opt/suid-audit/rpc-wrap
