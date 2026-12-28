```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/forms.cfg
frontend fe_forms
    bind *:8531
    default_backend be_forms
backend be_forms
    option httpchk GET /healthz
    server s1 127.0.0.1:9531 check
EOF
```
