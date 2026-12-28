```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/chat.cfg
frontend fe_chat
    bind *:8514
    default_backend be_chat
backend be_chat
    option httpchk GET /healthz
    server s1 127.0.0.1:9514 check
EOF
```
