```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-key.conf
namespace key {
  prefix = key/
  mailbox Sent { auto = subscribe }
}
EOF
```
