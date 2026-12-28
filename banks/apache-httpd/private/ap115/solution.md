```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-metrics.conf
ProxyPass /metrics http://127.0.0.1:9254/metrics
ProxyPassReverse /metrics http://127.0.0.1:9254/metrics
EOF
```
