```bash
mkdir -p /etc/nginx/conf.d
cat <<'EOF' > /etc/nginx/conf.d/limitreq.conf
limit_req_zone
EOF
```
