```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/cms.caddy
cms.internal {
    reverse_proxy 127.0.0.1:8596
    encode gzip
}
EOF
```
