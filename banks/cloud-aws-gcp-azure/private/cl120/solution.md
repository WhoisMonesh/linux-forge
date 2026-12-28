```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/peak-lifecycle.json
{"Rules":[{"ID":"expire-peak","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
