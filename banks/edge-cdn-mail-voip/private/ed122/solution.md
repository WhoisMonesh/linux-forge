```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-map.conf
namespace map {
  prefix = map/
  mailbox Sent { auto = subscribe }
}
EOF
```
