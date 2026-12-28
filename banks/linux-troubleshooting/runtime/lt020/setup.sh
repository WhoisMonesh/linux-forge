#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-chat.conf
# SSH policy drop-in for chat
PermitRootLogin yes
PasswordAuthentication no
MaxAuthTries 3
EOF
