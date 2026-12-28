```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/grpc.cf
grpc.corp.internal smtp:[10.40.1.54]:25
EOF
```
