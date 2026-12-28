```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/files.caddy
files.internal {
    reverse_proxy 127.0.0.1:8608
    encode gzip
}
EOF
```
