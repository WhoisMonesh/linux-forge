#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/pkg-wrap
chmod 4755 /opt/suid-audit/pkg-wrap
