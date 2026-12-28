```bash
mkdir -p /etc/haproxy/conf.d
cat <<'EOF' > /etc/haproxy/conf.d/fraud.cfg
frontend fe_fraud
    bind *:8533
    default_backend be_fraud
backend be_fraud
    option httpchk GET /healthz
    server s1 127.0.0.1:9533 check
EOF
```
