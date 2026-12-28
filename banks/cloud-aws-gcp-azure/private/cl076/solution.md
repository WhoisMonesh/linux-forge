```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/cloud-lifecycle.json
{"Rules":[{"ID":"expire-cloud","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
