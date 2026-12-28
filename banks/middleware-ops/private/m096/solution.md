```bash
mkdir -p /etc/cron.d
cat <<'EOF' > /etc/cron.d/ldap-sync
15 2 * * * root /usr/local/bin/ldap-sync.sh
EOF
```
