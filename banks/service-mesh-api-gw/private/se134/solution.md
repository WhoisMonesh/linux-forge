```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/batch.yaml
name: batch_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9309
EOF
```
