```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/journal-err.sh
#!/usr/bin/env bash
journalctl
EOF
chmod +x /usr/local/bin/journal-err.sh
```
