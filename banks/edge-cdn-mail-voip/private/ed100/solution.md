```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-flag.conf
namespace flag {
  prefix = flag/
  mailbox Sent { auto = subscribe }
}
EOF
```
