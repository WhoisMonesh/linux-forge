```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/evt.exports
/srv/nfs/evt 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
