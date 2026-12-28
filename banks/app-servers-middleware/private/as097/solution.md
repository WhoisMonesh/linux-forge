```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/config.caddy
config.internal {
    reverse_proxy 127.0.0.1:8597
    encode gzip
}
EOF
```
