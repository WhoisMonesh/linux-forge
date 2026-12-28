```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/matrix-lifecycle.json
{"Rules":[{"ID":"expire-matrix","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
