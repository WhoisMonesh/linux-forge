```bash
mkdir -p /etc/apache2/conf-available
cat <<'EOF' > /etc/apache2/conf-available/proxy-grpc.conf
ProxyPass /grpc http://127.0.0.1:9236/grpc
ProxyPassReverse /grpc http://127.0.0.1:9236/grpc
EOF
```
