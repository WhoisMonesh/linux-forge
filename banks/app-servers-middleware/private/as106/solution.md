```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/export.caddy
export.internal {
    reverse_proxy 127.0.0.1:8606
    encode gzip
}
EOF
```
