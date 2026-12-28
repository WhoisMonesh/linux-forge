```bash
mkdir -p /etc/fail2ban/jail.d
cat <<'EOF' > /etc/fail2ban/jail.d/nginx-auth.local
enabled = true
EOF
```
