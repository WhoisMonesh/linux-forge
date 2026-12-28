```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/svc-watch.sh
#!/usr/bin/env bash
systemctl is-active
EOF
chmod +x /usr/local/bin/svc-watch.sh
```
