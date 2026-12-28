```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-gw.conf
namespace gw {
  prefix = gw/
  mailbox Sent { auto = subscribe }
}
EOF
```
