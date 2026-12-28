```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/forge-lifecycle.json
{"Rules":[{"ID":"expire-forge","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
