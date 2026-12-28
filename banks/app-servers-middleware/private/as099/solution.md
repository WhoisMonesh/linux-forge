```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/dashboard.caddy
dashboard.internal {
    reverse_proxy 127.0.0.1:8599
    encode gzip
}
EOF
```
