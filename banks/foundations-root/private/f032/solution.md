```bash
mkdir -p /etc/sudoers.d
cat <<'EOF' > /etc/sudoers.d/dns-mgr
dns-mgr ALL=(ALL) NOPASSWD:/usr/bin/dig
EOF
chmod 0440 /etc/sudoers.d/dns-mgr
```
