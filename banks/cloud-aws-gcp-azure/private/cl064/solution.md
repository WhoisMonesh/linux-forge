```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/delta-lifecycle.json
{"Rules":[{"ID":"expire-delta","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
