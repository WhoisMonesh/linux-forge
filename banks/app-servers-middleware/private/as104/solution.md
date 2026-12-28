```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/erp.caddy
erp.internal {
    reverse_proxy 127.0.0.1:8604
    encode gzip
}
EOF
```
