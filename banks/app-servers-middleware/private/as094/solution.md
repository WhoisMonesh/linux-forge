```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/chat.caddy
chat.internal {
    reverse_proxy 127.0.0.1:8594
    encode gzip
}
EOF
```
