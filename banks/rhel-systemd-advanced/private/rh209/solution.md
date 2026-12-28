```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/cms.conf
d /run/cms 0750 root root 1d
EOF
```
