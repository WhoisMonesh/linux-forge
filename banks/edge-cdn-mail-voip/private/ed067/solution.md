```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-app.conf
namespace app {
  prefix = app/
  mailbox Sent { auto = subscribe }
}
EOF
```
