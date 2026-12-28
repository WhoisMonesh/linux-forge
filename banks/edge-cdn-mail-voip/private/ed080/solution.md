```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cdn.conf
namespace cdn {
  prefix = cdn/
  mailbox Sent { auto = subscribe }
}
EOF
```
