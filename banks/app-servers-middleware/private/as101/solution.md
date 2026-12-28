```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/docs.caddy
docs.internal {
    reverse_proxy 127.0.0.1:8601
    encode gzip
}
EOF
```
