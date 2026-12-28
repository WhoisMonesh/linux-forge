```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/forum.caddy
forum.internal {
    reverse_proxy 127.0.0.1:8612
    encode gzip
}
EOF
```
