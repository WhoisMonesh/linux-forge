```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-idx.conf
namespace idx {
  prefix = idx/
  mailbox Sent { auto = subscribe }
}
EOF
```
