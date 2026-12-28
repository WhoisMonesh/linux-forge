```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/mem-report.sh
#!/usr/bin/env bash
free -h
EOF
chmod +x /usr/local/bin/mem-report.sh
```
