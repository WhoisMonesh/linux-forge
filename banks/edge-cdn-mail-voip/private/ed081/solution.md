```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-cert.conf
namespace cert {
  prefix = cert/
  mailbox Sent { auto = subscribe }
}
EOF
```
