#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/bak-tool
chmod 4755 /opt/suid-audit/bak-tool
