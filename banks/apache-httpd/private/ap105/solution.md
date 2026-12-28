```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-jobs.conf
ProxyPass /jobs http://127.0.0.1:9244/jobs
ProxyPassReverse /jobs http://127.0.0.1:9244/jobs
EOF
```
