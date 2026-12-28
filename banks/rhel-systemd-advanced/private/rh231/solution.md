```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/grpc.conf
d /run/grpc 0750 root root 1d
EOF
```
