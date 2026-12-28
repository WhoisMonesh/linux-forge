```bash
mkdir -p /etc/dovecot/conf.d
cat <<'EOF' > /etc/dovecot/conf.d/90-git.conf
namespace git {
  prefix = git/
  mailbox Sent { auto = subscribe }
}
EOF
```
