```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bus.conf
namespace bus {
  prefix = bus/
  mailbox Sent { auto = subscribe }
}
EOF
```
