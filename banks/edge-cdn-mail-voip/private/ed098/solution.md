```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-file.conf
namespace file {
  prefix = file/
  mailbox Sent { auto = subscribe }
}
EOF
```
