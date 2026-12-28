#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-mercury.conf
PermitRootLogin yes
EOF
