```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/carbon-lifecycle.json
{"Rules":[{"ID":"expire-carbon","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
