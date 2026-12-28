```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/lens-lifecycle.json
{"Rules":[{"ID":"expire-lens","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
