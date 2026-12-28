```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/batch.conf
d /run/batch 0750 root root 1d
EOF
```
