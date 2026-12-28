#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/log-grab
chmod 4755 /opt/suid-audit/log-grab
