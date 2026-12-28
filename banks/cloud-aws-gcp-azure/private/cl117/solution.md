```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/orbit-lifecycle.json
{"Rules":[{"ID":"expire-orbit","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
