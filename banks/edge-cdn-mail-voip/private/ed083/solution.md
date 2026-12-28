```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-ci.conf
namespace ci {
  prefix = ci/
  mailbox Sent { auto = subscribe }
}
EOF
```
