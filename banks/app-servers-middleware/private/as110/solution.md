```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/flags.caddy
flags.internal {
    reverse_proxy 127.0.0.1:8610
    encode gzip
}
EOF
```
