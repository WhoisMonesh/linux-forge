#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-cloud.conf
PermitRootLogin yes
EOF
