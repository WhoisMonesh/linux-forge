```bash
mkdir -p /etc/ssh/sshd_config.d
cat <<'EOF' > /etc/ssh/sshd_config.d/01-banner.conf
Banner /etc/issue.net
EOF
```
