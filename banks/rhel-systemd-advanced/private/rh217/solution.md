```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/edge.conf
d /run/edge 0750 root root 1d
EOF
```
