```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/auth.caddy
auth.internal {
    reverse_proxy 127.0.0.1:8587
    encode gzip
}
EOF
```
