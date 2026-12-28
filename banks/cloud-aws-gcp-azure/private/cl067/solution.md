```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/theta-lifecycle.json
{"Rules":[{"ID":"expire-theta","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
