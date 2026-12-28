```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-ledger.conf
ProxyPass /ledger http://127.0.0.1:9246/ledger
ProxyPassReverse /ledger http://127.0.0.1:9246/ledger
EOF
```
