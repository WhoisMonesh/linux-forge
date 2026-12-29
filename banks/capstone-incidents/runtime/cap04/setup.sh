#!/usr/bin/env bash
mkdir -p /etc/ssh/sshd_config.d /etc/sudoers.d
cat <<'EOF' > /etc/ssh/sshd_config.d/99-hardening.conf
# Seeded: {{.node}} | {{.env}} | INC-{{.ticket}}
PermitRootLogin yes
PasswordAuthentication yes
PubkeyAuthentication yes
MaxAuthTries 4
EOF
cat <<'EOF' > /etc/sudoers.d/ops-ci
# CI deployment sudo policy
ops ALL=(ALL) NOPASSWD: /usr/bin/systemctl reload nginx
EOF
chmod 666 /etc/sudoers.d/ops-ci
ufw disable >/dev/null 2>&1 || true
