```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-api.conf
namespace api {
  prefix = api/
  mailbox Sent { auto = subscribe }
}
EOF
```
