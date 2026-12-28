```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/oasis-lifecycle.json
{"Rules":[{"ID":"expire-oasis","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
