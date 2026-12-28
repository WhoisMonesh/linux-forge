```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/blog.caddy
blog.internal {
    reverse_proxy 127.0.0.1:8589
    encode gzip
}
EOF
```
