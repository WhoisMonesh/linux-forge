```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-edge.conf
namespace edge {
  prefix = edge/
  mailbox Sent { auto = subscribe }
}
EOF
```
