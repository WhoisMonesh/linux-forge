```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/jade-lifecycle.json
{"Rules":[{"ID":"expire-jade","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
