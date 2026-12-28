```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/iam.conf
acl allow_iam dstdomain .iam.internal
http_access allow allow_iam
EOF
```
