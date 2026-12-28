```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ing.conf
namespace ing {
  prefix = ing/
  mailbox Sent { auto = subscribe }
}
EOF
```
