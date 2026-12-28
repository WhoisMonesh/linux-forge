```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/deploy-bot
deploy-bot ALL=(ALL) NOPASSWD:/usr/bin/systemctl restart nginx
EOF
chmod 0440 /etc/sudoers.d/deploy-bot
```
