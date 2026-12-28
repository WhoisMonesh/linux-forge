```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/meadow-lifecycle.json
{"Rules":[{"ID":"expire-meadow","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
