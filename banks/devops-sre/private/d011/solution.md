```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/dns-probe.sh
#!/usr/bin/env bash
dig +short
EOF
chmod +x /usr/local/bin/dns-probe.sh
```
