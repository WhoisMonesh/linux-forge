```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/lvm-check.sh
#!/usr/bin/env bash
lvs
EOF
chmod +x /usr/local/bin/lvm-check.sh
```
