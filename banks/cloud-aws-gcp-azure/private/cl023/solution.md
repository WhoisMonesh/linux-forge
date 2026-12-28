```bash
mkdir -p /opt/cloud/aws/iam
cat <<'EOF' > /opt/cloud/aws/iam/edge.json
{"Version":"2012-10-17","Statement":[{"Effect":"Allow","Action":["s3:GetObject"],"Resource":"arn:aws:s3:::edge-bucket/*"}]}
EOF
```
