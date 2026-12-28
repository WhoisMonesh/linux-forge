```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/geo.caddy
geo.internal {
    reverse_proxy 127.0.0.1:8615
    encode gzip
}
EOF
```
