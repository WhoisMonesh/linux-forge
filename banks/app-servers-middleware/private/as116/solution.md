```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/graphql.caddy
graphql.internal {
    reverse_proxy 127.0.0.1:8616
    encode gzip
}
EOF
```
