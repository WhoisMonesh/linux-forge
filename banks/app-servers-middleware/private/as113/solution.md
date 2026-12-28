```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/fraud.caddy
fraud.internal {
    reverse_proxy 127.0.0.1:8613
    encode gzip
}
EOF
```
