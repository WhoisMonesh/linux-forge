```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/limitconn.conf
limit_conn_zone
EOF
```
