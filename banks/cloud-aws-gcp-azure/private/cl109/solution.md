```bash
mkdir -p /opt/cloud/aws/s3
cat <<'EOF' > /opt/cloud/aws/s3/mesh-lifecycle.json
{"Rules":[{"ID":"expire-mesh","Status":"Enabled","Expiration":{"Days":90}}]}
EOF
```
