```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/drift-lifecycle.json
{"Rules":[{"ID":"expire-drift","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
