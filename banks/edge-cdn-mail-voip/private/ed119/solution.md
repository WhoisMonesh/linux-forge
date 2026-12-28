```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-kiosk.conf
namespace kiosk {
  prefix = kiosk/
  mailbox Sent { auto = subscribe }
}
EOF
```
