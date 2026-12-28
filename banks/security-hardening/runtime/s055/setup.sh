#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/net-probe
chmod 4755 /opt/suid-audit/net-probe
