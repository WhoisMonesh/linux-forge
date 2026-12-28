```bash
mkdir -p /usr/local/bin
cat <<'EOF' > /usr/local/bin/cpu-check.sh
#!/usr/bin/env bash
nproc
EOF
chmod +x /usr/local/bin/cpu-check.sh
```
