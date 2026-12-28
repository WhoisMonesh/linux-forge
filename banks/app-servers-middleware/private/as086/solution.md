```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/audit.caddy
audit.internal {
    reverse_proxy 127.0.0.1:8586
    encode gzip
}
EOF
```
