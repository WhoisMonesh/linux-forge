```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/hr.conf
acl allow_hr dstdomain .hr.internal
http_access allow allow_hr
EOF
```
