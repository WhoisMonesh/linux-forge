```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/form.conf
acl allow_form dstdomain .form.internal
http_access allow allow_form
EOF
```
