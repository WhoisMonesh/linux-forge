```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-blob.conf
namespace blob {
  prefix = blob/
  mailbox Sent { auto = subscribe }
}
EOF
```
