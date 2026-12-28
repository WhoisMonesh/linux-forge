#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/fix-mesh.conf
# SSH policy drop-in for mesh
PermitRootLogin yes
PasswordAuthentication no
MaxAuthTries 3
EOF
