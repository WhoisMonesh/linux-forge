```bash
mkdir -p /etc/caddy/sites
cat <<'EOF' > /etc/caddy/sites/forms.caddy
forms.internal {
    reverse_proxy 127.0.0.1:8611
    encode gzip
}
EOF
```
