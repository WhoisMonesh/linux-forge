```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cdn.exports
/srv/nfs/cdn 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
