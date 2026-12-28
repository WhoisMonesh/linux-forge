```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/nexus-lifecycle.json
{"Rules":[{"ID":"expire-nexus","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
