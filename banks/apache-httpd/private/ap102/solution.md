```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-ingest.conf
ProxyPass /ingest http://127.0.0.1:9241/ingest
ProxyPassReverse /ingest http://127.0.0.1:9241/ingest
EOF
```
