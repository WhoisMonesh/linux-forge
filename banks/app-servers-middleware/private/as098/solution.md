```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/crm.caddy
crm.internal {
    reverse_proxy 127.0.0.1:8598
    encode gzip
}
EOF
```
