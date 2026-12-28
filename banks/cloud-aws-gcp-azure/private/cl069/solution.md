```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/apex-lifecycle.json
{"Rules":[{"ID":"expire-apex","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
