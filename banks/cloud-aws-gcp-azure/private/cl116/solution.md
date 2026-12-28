```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/onyx-lifecycle.json
{"Rules":[{"ID":"expire-onyx","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
