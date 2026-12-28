```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-fw.conf
namespace fw {
  prefix = fw/
  mailbox Sent { auto = subscribe }
}
EOF
```
