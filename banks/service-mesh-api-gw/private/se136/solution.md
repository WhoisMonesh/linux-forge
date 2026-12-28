```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/blob.yaml
name: blob_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9311
EOF
```
