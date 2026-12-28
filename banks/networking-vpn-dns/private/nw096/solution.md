```bash
mkdir -p /etc/coredns/conf.d
cat <<'EOF' > /etc/coredns/conf.d/iron.corefile
iron.local:53 {
    forward . 10.20.30.1
    cache 30
}
EOF
```
