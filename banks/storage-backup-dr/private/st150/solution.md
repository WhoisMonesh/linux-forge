```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cron.exports
/srv/nfs/cron 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
