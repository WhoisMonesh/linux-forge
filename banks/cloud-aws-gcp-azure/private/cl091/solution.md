```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/glide-lifecycle.json
{"Rules":[{"ID":"expire-glide","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
