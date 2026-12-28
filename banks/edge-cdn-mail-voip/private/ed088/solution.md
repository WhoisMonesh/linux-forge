```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cron.conf
namespace cron {
  prefix = cron/
  mailbox Sent { auto = subscribe }
}
EOF
```
