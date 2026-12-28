```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-alert.conf
namespace alert {
  prefix = alert/
  mailbox Sent { auto = subscribe }
}
EOF
```
