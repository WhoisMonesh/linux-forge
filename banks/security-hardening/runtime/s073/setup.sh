#!/usr/bin/env bash
mkdir -p /opt/suid-audit
echo '#!/bin/sh' > /opt/suid-audit/adm-wrap
chmod 4755 /opt/suid-audit/adm-wrap
