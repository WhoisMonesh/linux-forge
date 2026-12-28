```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/gql.conf
d /run/gql 0750 root root 1d
EOF
```
