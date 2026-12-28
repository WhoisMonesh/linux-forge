```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-bill.conf
namespace bill {
  prefix = bill/
  mailbox Sent { auto = subscribe }
}
EOF
```
