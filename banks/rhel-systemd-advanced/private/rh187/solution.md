```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/acct.conf
d /run/acct 0750 root root 1d
EOF
```
