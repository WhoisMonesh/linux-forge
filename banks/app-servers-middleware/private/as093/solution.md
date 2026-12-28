```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/cdn.caddy
cdn.internal {
    reverse_proxy 127.0.0.1:8593
    encode gzip
}
EOF
```
