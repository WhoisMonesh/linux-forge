```bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/05-empty.conf
PermitEmptyPasswords no
EOF
```
