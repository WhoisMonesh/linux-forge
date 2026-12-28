```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-inv.conf
namespace inv {
  prefix = inv/
  mailbox Sent { auto = subscribe }
}
EOF
```
