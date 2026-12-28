```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/inv.exports
/srv/nfs/inv 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
