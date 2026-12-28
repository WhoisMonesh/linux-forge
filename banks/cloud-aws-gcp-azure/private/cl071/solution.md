```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/beacon-lifecycle.json
{"Rules":[{"ID":"expire-beacon","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
