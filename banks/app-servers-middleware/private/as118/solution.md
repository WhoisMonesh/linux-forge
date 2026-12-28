```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/helpdesk.caddy
helpdesk.internal {
    reverse_proxy 127.0.0.1:8618
    encode gzip
}
EOF
```
