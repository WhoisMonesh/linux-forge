```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/api.caddy
api.internal {
    reverse_proxy 127.0.0.1:8584
    encode gzip
}
EOF
```
