```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-grpc.conf
namespace grpc {
  prefix = grpc/
  mailbox Sent { auto = subscribe }
}
EOF
```
