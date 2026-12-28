```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/nimbus-lifecycle.json
{"Rules":[{"ID":"expire-nimbus","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
