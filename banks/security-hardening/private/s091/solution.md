```bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/sshd.local
maxretry = 3
EOF
```
