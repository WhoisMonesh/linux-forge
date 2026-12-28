```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/fw-operator
fw-operator ALL=(ALL) NOPASSWD:/usr/sbin/ufw
EOF
chmod 0440 /etc/sudoers.d/fw-operator
```
