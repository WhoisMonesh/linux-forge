```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/meteor-lifecycle.json
{"Rules":[{"ID":"expire-meteor","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
