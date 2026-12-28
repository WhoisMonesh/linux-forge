#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-form.conf
# SSH policy drop-in for form
PermitRootLogin yes
PasswordAuthentication no
MaxAuthTries 3
EOF
