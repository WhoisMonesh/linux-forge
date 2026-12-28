```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/email.caddy
email.internal {
    reverse_proxy 127.0.0.1:8603
    encode gzip
}
EOF
```
