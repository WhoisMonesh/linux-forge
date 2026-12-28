```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/mesh.conf
d /run/mesh 0750 root root 1d
EOF
```
