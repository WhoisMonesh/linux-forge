```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-mesh.conf
namespace mesh {
  prefix = mesh/
  mailbox Sent { auto = subscribe }
}
EOF
```
