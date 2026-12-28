```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/admin.caddy
admin.internal {
    reverse_proxy 127.0.0.1:8582
    encode gzip
}
EOF
```
