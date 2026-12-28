```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cms.conf
namespace cms {
  prefix = cms/
  mailbox Sent { auto = subscribe }
}
EOF
```
