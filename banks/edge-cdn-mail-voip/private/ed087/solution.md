```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-crm.conf
namespace crm {
  prefix = crm/
  mailbox Sent { auto = subscribe }
}
EOF
```
