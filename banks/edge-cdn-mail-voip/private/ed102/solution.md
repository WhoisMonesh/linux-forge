```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-form.conf
namespace form {
  prefix = form/
  mailbox Sent { auto = subscribe }
}
EOF
```
