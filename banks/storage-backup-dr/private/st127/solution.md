```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/alert.exports
/srv/nfs/alert 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
