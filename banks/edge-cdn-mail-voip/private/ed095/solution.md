```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-evt.conf
namespace evt {
  prefix = evt/
  mailbox Sent { auto = subscribe }
}
EOF
```
