```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/mail.conf
acl allow_mail dstdomain .mail.internal
http_access allow allow_mail
EOF
```
