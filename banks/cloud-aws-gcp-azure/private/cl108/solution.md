```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/mercury-lifecycle.json
{"Rules":[{"ID":"expire-mercury","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
