```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/atlas-lifecycle.json
{"Rules":[{"ID":"expire-atlas","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
