```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/accounts.caddy
accounts.internal {
    reverse_proxy 127.0.0.1:8581
    encode gzip
}
EOF
```
