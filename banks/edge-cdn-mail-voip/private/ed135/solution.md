```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/bill.conf
acl allow_bill dstdomain .bill.internal
http_access allow allow_bill
EOF
```
