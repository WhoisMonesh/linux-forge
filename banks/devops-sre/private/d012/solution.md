```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/http-probe.sh
#!/usr/bin/env bash
curl -sf
EOF
chmod +x /usr/local/bin/http-probe.sh
```
