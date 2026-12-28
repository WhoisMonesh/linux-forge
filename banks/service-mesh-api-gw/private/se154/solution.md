```bash
mkdir -p /etc/envoy/clusters
cat <<'EOF' > /etc/envoy/clusters/docs.yaml
name: docs_cluster
type: STRICT_DNS
connect_timeout: 2s
# port 9329
EOF
```
