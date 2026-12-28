```bash
mkdir -p /etc/exports.d
cat <<'EOF' > /etc/exports.d/cms.exports
/srv/nfs/cms 10.20.30.0/24(rw,sync,no_subtree_check)
EOF
```
