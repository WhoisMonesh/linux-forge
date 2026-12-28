```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/files.cfg
frontend fe_files
    bind *:8528
    default_backend be_files
backend be_files
    option httpchk GET /healthz
    server s1 127.0.0.1:9528 check
EOF
```
