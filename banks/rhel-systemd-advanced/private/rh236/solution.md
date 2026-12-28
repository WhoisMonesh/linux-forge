```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/iam.conf
d /run/iam 0750 root root 1d
EOF
```
