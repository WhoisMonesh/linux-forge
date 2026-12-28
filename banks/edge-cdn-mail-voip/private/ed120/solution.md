```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-log.conf
namespace log {
  prefix = log/
  mailbox Sent { auto = subscribe }
}
EOF
```
