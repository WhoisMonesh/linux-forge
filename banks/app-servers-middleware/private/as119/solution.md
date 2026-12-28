```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/hr.caddy
hr.internal {
    reverse_proxy 127.0.0.1:8619
    encode gzip
}
EOF
```
