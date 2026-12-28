```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/events.caddy
events.internal {
    reverse_proxy 127.0.0.1:8605
    encode gzip
}
EOF
```
