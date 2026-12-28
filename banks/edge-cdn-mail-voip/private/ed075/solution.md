```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-boot.conf
namespace boot {
  prefix = boot/
  mailbox Sent { auto = subscribe }
}
EOF
```
