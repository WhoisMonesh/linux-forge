```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-auto.conf
namespace auto {
  prefix = auto/
  mailbox Sent { auto = subscribe }
}
EOF
```
