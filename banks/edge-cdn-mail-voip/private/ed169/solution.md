```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/grpc.conf
acl allow_grpc dstdomain .grpc.internal
http_access allow allow_grpc
EOF
```
