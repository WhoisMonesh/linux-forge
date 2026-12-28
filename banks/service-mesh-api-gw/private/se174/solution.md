```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/iam.yaml
name: iam_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9349
EOF
```
