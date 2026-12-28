```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/data.caddy
data.internal {
    reverse_proxy 127.0.0.1:8600
    encode gzip
}
EOF
```
