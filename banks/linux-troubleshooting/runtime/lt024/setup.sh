#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-core.conf
# SSH policy drop-in for core
PermitRootLogin yes
PasswordAuthentication no
MaxAuthTries 3
EOF
