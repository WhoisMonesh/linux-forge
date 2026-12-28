```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/identity.caddy
identity.internal {
    reverse_proxy 127.0.0.1:8620
    encode gzip
}
EOF
```
