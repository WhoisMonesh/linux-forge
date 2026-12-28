```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/dns.cf
dns.corp.internal smtp:[10.40.1.38]:25
EOF
```
