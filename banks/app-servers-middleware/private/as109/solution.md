```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/finance.caddy
finance.internal {
    reverse_proxy 127.0.0.1:8609
    encode gzip
}
EOF
```
