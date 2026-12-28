```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/billing.caddy
billing.internal {
    reverse_proxy 127.0.0.1:8588
    encode gzip
}
EOF
```
